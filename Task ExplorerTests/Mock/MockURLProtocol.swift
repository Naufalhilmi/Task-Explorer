//
//  MockURLProtocol.swift
//  Task ExplorerTests
//
//  Created by Naufal Hilmi on 20/05/26.
//

import XCTest
import Foundation

final class MockURLProtocol: URLProtocol {

    static var stubResponseData: Data?
    static var response: URLResponse?
    static var error: Error?

    override class func canInit(
        with request: URLRequest
    ) -> Bool {

        true
    }

    override class func canonicalRequest(
        for request: URLRequest
    ) -> URLRequest {

        request
    }

    override func startLoading() {

        if let error = MockURLProtocol.error {

            client?.urlProtocol(
                self,
                didFailWithError: error
            )

            return
        }

        if let response = MockURLProtocol.response {

            client?.urlProtocol(
                self,
                didReceive: response,
                cacheStoragePolicy: .notAllowed
            )
        }

        if let data = MockURLProtocol.stubResponseData {

            client?.urlProtocol(
                self,
                didLoad: data
            )
        }

        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}
