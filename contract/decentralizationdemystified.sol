// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Decentralization Demystified - A simple decentralized knowledge-sharing platform
/// @notice This contract allows users to post topics and upvote community contributions.
/// @dev Example for educational purposes only.
contract DecentralizationDemystified {
    // Structure representing a topic
    struct Topic {
        uint256 id;
        address creator;
        string title;
        string description;
        uint256 upvotes;
        bool exists;
    }

    // Mapping from topic ID to Topic
    mapping(uint256 => Topic) public topics;
    // Mapping to track who has upvoted which topic
    mapping(uint256 => mapping(address => bool)) public hasUpvoted;

    // Total number of topics created
    uint256 public topicCount;

    // Events for logging
    event TopicCreated(uint256 topicId, address indexed creator, string title);
    event TopicUpvoted(uint256 topicId, address indexed voter);

    /// @notice Create a new topic for discussion
    /// @param _title Title of the topic
    /// @param _description Short description of the topic
    function createTopic(string memory _title, string memory _description) external {
        require(bytes(_title).length > 0, "Title cannot be empty");
        require(bytes(_description).length > 0, "Description cannot be empty");

        topicCount++;
        topics[topicCount] = Topic({
            id: topicCount,
            creator: msg.sender,
            title: _title,
            description: _description,
            upvotes: 0,
            exists: true
        });

        emit TopicCreated(topicCount, msg.sender, _title);
    }

    /// @notice Allows users to upvote an existing topic
    /// @param _topicId ID of the topic to upvote
    function upvoteTopic(uint256 _topicId) external {
        require(topics[_topicId].exists, "Topic does not exist");
        require(!hasUpvoted[_topicId][msg.sender], "You already upvoted this topic");

        topics[_topicId].upvotes++;
        hasUpvoted[_topicId][msg.sender] = true;

        emit TopicUpvoted(_topicId, msg.sender);
    }

    /// @notice Returns topic details
    /// @param _topicId ID of the topic
    /// @return title, description, creator, and total upvotes
    function getTopic(uint256 _topicId)
        external
        view
        returns (string memory, string memory, address, uint256)
    {
        require(topics[_topicId].exists, "Topic not found");
        Topic memory topic = topics[_topicId];
        return (topic.title, topic.description, topic.creator, topic.upvotes);
    }
}
