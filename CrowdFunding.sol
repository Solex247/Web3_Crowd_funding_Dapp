// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title CrowdFunding
 * @dev A basic crowdfunding contract that allows users to create crowd funding project,
 * fund them, and withdraw funds if the funding goal is met.
 */
contract CrowdFunding {
    
    // Define the structure of a Project
    struct Project {
        address payable owner;       // Owner of the campaign
        string title;                // Title of the campaign
        string description;          // Description of the campaign
        uint256 goal;                // Funding goal in wei
        uint256 deadline;            // Deadline (timestamp)
        uint256 balance;             // Current funds raised
        bool isDeleted;              // Flag to indicate if project is deleted
    }

    // Mapping to store all projects using unique IDs
    mapping(uint256 => Project) public projects;

    // Counter to keep track of number of projects created
    uint256 public projectCount;

    // Events to notify frontend or external apps
    event ProjectCreated(uint256 projectId, address owner, string title, uint256 goal, uint256 deadline);
    event Funded(uint256 projectId, address funder, uint256 amount);
    event Withdrawn(uint256 projectId, uint256 amount);
    event ProjectDeleted(uint256 projectId);

    // Modifier to restrict function access to the owner of a project
    modifier onlyOwner(uint256 _id) {
        require(projects[_id].owner == msg.sender, "You are not the project owner");
        _;
    }

    // Modifier to prevent actions on deleted projects
    modifier notDeleted(uint256 _id) {
        require(!projects[_id].isDeleted, "Project deleted");
        _;
    }

    /**
     * @notice Create a new crowdfunding project
     * @param _title Title of the project
     * @param _desc Description of the project
     * @param _goal Funding goal (in wei)
     * @param _durationInDays Duration of campaign in days
     */
    function createProject(
        string memory _title, 
        string memory _desc, 
        uint256 _goal, 
        uint256 _durationInDays
    ) public {
        projectCount++;
        projects[projectCount] = Project(
            payable(msg.sender),
            _title,
            _desc,
            _goal,
            block.timestamp + (_durationInDays * 1 days),
            0,
            false
        );
        emit ProjectCreated(projectCount, msg.sender, _title, _goal, projects[projectCount].deadline);
    }

    /**
     * @notice Fund a project by sending Ether
     * @param _id ID of the project to fund
     */
    function fundProject(uint256 _id) public payable notDeleted(_id) {
        Project storage p = projects[_id];
        require(block.timestamp <= p.deadline, "Project deadline passed");
        p.balance += msg.value;
        emit Funded(_id, msg.sender, msg.value);
    }

    /**
     * @notice Withdraw funds if the goal has been met
     * @param _id ID of the project
     * @dev Only the project owner can call this function
     */
    function withdrawFunds(uint256 _id) public onlyOwner(_id) notDeleted(_id) {
        Project storage p = projects[_id];
        // Enforce that the deadline has passed before withdrawing
        require(block.timestamp >= p.deadline, "Cannot withdraw before deadline");
        require(p.balance >= p.goal, "Funding goal not met");
        
        uint256 amount = p.balance;
        p.balance = 0;  // Reset the balance to prevent re-entrancy
        p.owner.transfer(amount);
        emit Withdrawn(_id, amount);
    }

    /**
     * @notice View the balance of a project
     * @param _id ID of the project
     * @return The amount of Ether raised (in wei)
     */
    function getBalance(uint256 _id) public view returns (uint256) {
        require(!projects[_id].isDeleted, "Project deleted");
        return projects[_id].balance;
    }

    /**
     * @notice Return a list of all active (non-deleted) projects
     * @return An array of Project structs
     */
    function getAllProjects() public view returns (Project[] memory) {
        uint256 total = projectCount;
        uint256 currentIndex = 0;

        // Temporary array to hold non-deleted projects
        Project[] memory temp = new Project[](total);
        for (uint256 i = 1; i <= total; i++) {
            if (!projects[i].isDeleted) {
                temp[currentIndex] = projects[i];
                currentIndex++;
            }
        }

        // Resize the array to exclude empty slots
        Project[] memory result = new Project[](currentIndex);
        for (uint256 j = 0; j < currentIndex; j++) {
            result[j] = temp[j];
        }

        return result;
    }

    /**
     * @notice Mark a project as deleted (soft delete)
     * @param _id ID of the project to delete
     * @dev Only the project owner can delete the project
     */
    function deleteProject(uint256 _id) external onlyOwner(_id) {
        projects[_id].isDeleted = true;
        emit ProjectDeleted(_id);
    }
}
