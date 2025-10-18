// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract ToDoList {
    // Define a Task structure
    struct Task {
        uint id;
        string content;
        bool completed;
    }

    // Mapping to store tasks for each user (address)
    mapping(address => Task[]) private userTasks;

    // Event to notify frontend or listeners
    event TaskCreated(address user, uint taskId, string content);
    event TaskToggled(address user, uint taskId, bool completed);
    event TaskDeleted(address user, uint taskId);

    // Add a new task
    function addTask(string calldata _content) external {
        uint taskId = userTasks[msg.sender].length;
        userTasks[msg.sender].push(Task(taskId, _content, false));
        emit TaskCreated(msg.sender, taskId, _content);
    }

    // Get all tasks of the sender
    function getMyTasks() external view returns (Task[] memory) {
        return userTasks[msg.sender];
    }

    // Toggle task completion (done/undone)
    function toggleTask(uint _taskId) external {
        require(_taskId < userTasks[msg.sender].length, "Invalid Task ID");
        Task storage task = userTasks[msg.sender][_taskId];
        task.completed = !task.completed;
        emit TaskToggled(msg.sender, _taskId, task.completed);
    }

    // Delete a task (simple removal by swapping last element)
    function deleteTask(uint _taskId) external {
        require(_taskId < userTasks[msg.sender].length, "Invalid Task ID");
        uint lastIndex = userTasks[msg.sender].length - 1;
        if (_taskId != lastIndex) {
            userTasks[msg.sender][_taskId] = userTasks[msg.sender][lastIndex];
            userTasks[msg.sender][_taskId].id = _taskId;
        }
        userTasks[msg.sender].pop();
        emit TaskDeleted(msg.sender, _taskId);
    }
}
