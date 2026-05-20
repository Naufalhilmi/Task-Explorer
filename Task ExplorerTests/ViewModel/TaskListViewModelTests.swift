//
//  TaskListViewModelTests.swift
//  Task ExplorerTests
//
//  Created by Naufal Hilmi on 20/05/26.
//

import XCTest
@testable import Task_Explorer

final class TaskListViewModelTests: XCTestCase {

    // MARK: - Properties

    private var viewModel: TaskListViewModel!
    private var service: TaskService!

    // MARK: - Setup

    override func setUp() {
        super.setUp()

        let mockAPI = MockAPIClient()

        mockAPI.mockResult = [
            Task(
                id: 1,
                title: "Test Task",
                completed: false
            )
        ]

        service = TaskService(
            apiClient: mockAPI
        )

        viewModel = TaskListViewModel(
            service: service
        )
    }

    // MARK: - Tests

    func testFetchTasksSuccess() {

        // Given

        let expectation = expectation(
            description: "Fetch tasks success"
        )

        // When

        viewModel.onReload = {

            expectation.fulfill()
        }

        viewModel.fetchTasks()

        // Then

        waitForExpectations(timeout: 1)

        XCTAssertEqual(
            viewModel.numberOfRows(),
            1
        )

        XCTAssertEqual(
            viewModel.task(at: 0).title,
            "Test Task"
        )
    }
}
