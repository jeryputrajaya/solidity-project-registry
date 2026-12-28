// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title ProjectRegistry
/// @author Jery Putra Jaya
/// @notice A simple on-chain registry for portfolio projects.
/// @dev Only the contract owner can add projects. Anyone can read them.
contract ProjectRegistry {
    address public owner;

    struct Project {
        string title;
        string url;
        uint256 addedAt;
    }

    Project[] private projects;

    event ProjectAdded(string title, string url, uint256 addedAt);
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    /// @notice Add a new project to the registry.
    /// @param title Project title, for example "NFT Metadata Checker".
    /// @param url Public link to the project.
    function addProject(string calldata title, string calldata url) external onlyOwner {
        require(bytes(title).length > 0, "Project title cannot be empty");
        require(bytes(url).length > 0, "URL is empty");

        projects.push(Project({title: title, url: url, addedAt: block.timestamp}));
        emit ProjectAdded(title, url, block.timestamp);
    }

    /// @notice Get one project by its index (starting from 0).
    function getProject(uint256 index)
        external
        view
        returns (string memory title, string memory url, uint256 addedAt)
    {
        require(index < projects.length, "Project does not exist");
        Project storage project = projects[index];
        return (project.title, project.url, project.addedAt);
    }

    /// @notice Get the total number of registered projects.
    function projectCount() external view returns (uint256) {
        return projects.length;
    }

    /// @notice Transfer ownership to a new address.
    function transferOwnership(address newOwner) external onlyOwner {
        require(newOwner != address(0), "New owner is zero address");
        emit OwnershipTransferred(owner, newOwner);
        owner = newOwner;
    }
}
