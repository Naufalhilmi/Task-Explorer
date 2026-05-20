//
//  APIClientTests.swift
//  Task ExplorerTests
//
//  Created by Naufal Hilmi on 20/05/26.
//

import XCTest
import XCTest
@testable import Task_Explorer

final class APIClientTests: XCTestCase {

    private var apiClient: APIClient!

    override func setUp() {
        super.setUp()

        let configuration = URLSessionConfiguration.ephemeral

        configuration.protocolClasses = [
            MockURLProtocol.self
        ]

        let session = URLSession(
            configuration: configuration
        )

        apiClient = APIClient(
            session: session
        )
    }

    func testRequestSuccess() {
        let json = """
        [
            {
                "id": 1,
                "title": "Test Task",
                "completed": false
            }
        ]
        """

        MockURLProtocol.stubResponseData = json.data(
            using: .utf8
        )

        MockURLProtocol.response = HTTPURLResponse(
            url: URL(string: "https://test.com")!,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        )

        let expectation = expectation(
            description: "API Success"
        )

        // When

        apiClient.request(
            endpoint: .todos,
            type: [Task].self
        ) { result in

            switch result {

            case .success(let tasks):

                XCTAssertEqual(tasks.count, 1)

                XCTAssertEqual(
                    tasks.first?.title,
                    "Test Task"
                )

            case .failure:

                XCTFail("Expected success")
            }

            expectation.fulfill()
        }

        // Then

        waitForExpectations(timeout: 1)
    }
}
