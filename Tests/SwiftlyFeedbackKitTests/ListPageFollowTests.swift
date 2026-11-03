//  ListPageFollowTests.swift
//  SwiftlyFeedbackKitTests
//
//  RESILIENCE01 §9.1. A paged list stops following when the server's page number cannot
//  be trusted, and always stops within 100 follow-up requests. Each stub script is finite,
//  so a client that keeps following fails on an empty script instead of hanging.

import Foundation
import OSLog
import Testing
import os
@testable import SwiftlyFeedbackKit

@Suite("ListPageFollow", .serialized, .isolatedLogCapture)
struct ListPageFollowTests {

    enum ListKind: String, CaseIterable, Sendable {
        case feedback
        case comments

        var path: String {
            switch self {
            case .feedback: return "feedbacks"
            case .comments: return "feedbacks/11111111-1111-4111-8111-111111111111/comments"
            }
        }

        func row(_ index: Int) -> [String: Any] {
            let id = String(format: "AAAAAAAA-AAAA-4AAA-8AAA-%012d", index)
            switch self {
            case .feedback:
                return [
                    "id": id,
                    "title": "row content \(index)",
                    "description": "row content \(index)",
                    "status": "pending",
                    "category": "feature_request",
                    "user_id": ListPageFollowTests.userId,
                    "vote_count": 1,
                    "has_voted": false,
                    "comment_count": 0,
                    "created_at": "2023-11-14T22:13:20Z",
                    "updated_at": "2023-11-14T22:13:20Z",
                ]
            case .comments:
                return [
                    "id": id,
                    "content": "row content \(index)",
                    "user_id": ListPageFollowTests.userId,
                    "is_admin": false,
                    "created_at": "2023-11-14T22:13:20Z",
                ]
            }
        }

        /// The row count returned, so both generic paths share one assertion.
        func list(_ client: APIClient, page: Int?) async throws -> Int {
            switch self {
            case .feedback:
                return try await client.collectFeedbackList(path: path, queryItems: [], page: page, perPage: nil).count
            case .comments:
                return try await client.collectCommentList(path: path, queryItems: [], page: page, perPage: nil).count
            }
        }
    }

    private static let apiKey = "sf_test_stub_key_not_a_credential"
    fileprivate static let userId = "user-under-test"
    private static let scriptLength = 300

    private static func enqueue(
        _ stub: StubURLProtocol.Session,
        kind: ListKind,
        index: Int,
        meta: [String: Int]
    ) throws {
        let body: [String: Any] = ["items": [kind.row(index)], "meta": meta]
        stub.enqueueResponse(data: try JSONSerialization.data(withJSONObject: body))
    }

    private static func makeClient(_ stub: StubURLProtocol.Session) throws -> APIClient {
        APIClient(
            baseURL: try #require(URL(string: "https://stub.invalid/api/v1")),
            apiKey: apiKey,
            userId: userId,
            session: stub.urlSession
        )
    }

    /// Runs `body` and returns every "stopped following" line logged meanwhile.
    private static func capturingStops(_ body: () async throws -> Void) async throws -> [String] {
        let bucket = OSAllocatedUnfairLock(initialState: [String]())
        let savedGate = SDKLogGate.isEnabled
        SDKLogGate.setEnabled(true)
        SDKLogger.setTestingSink { message in
            guard message.contains("stopped following") else { return }
            bucket.withLock { $0.append(message) }
        }
        defer {
            SDKLogger.setTestingSink(nil)
            SDKLogGate.setEnabled(savedGate)
        }
        try await body()
        return bucket.withLock { $0 }
    }

    private static func expectClean(_ line: String) {
        #expect(!line.contains(apiKey))
        #expect(!line.contains(userId))
        #expect(!line.contains("row content"))
    }

    @Test("A stale echo stops after two requests and keeps page one", arguments: ListKind.allCases)
    func staleEcho(kind: ListKind) async throws {
        let stub = StubURLProtocol.Session()
        for index in 1...Self.scriptLength {
            try Self.enqueue(stub, kind: kind, index: index, meta: ["page": 1, "per_page": 1, "total_pages": 3])
        }
        let client = try Self.makeClient(stub)
        var rows = 0
        let lines = try await Self.capturingStops {
            rows = try await kind.list(client, page: nil)
        }
        #expect(stub.recordedRequests.count == 2)
        #expect(rows == 1)
        #expect(lines.count == 1)
        let line = try #require(lines.first)
        #expect(line.contains(kind.path))
        #expect(line.contains("requested page 2"))
        #expect(line.contains("received page 1"))
        Self.expectClean(line)
    }

    @Test("A follow-up without meta.page stops after two requests", arguments: ListKind.allCases)
    func missingPageOnFollowUp(kind: ListKind) async throws {
        let stub = StubURLProtocol.Session()
        try Self.enqueue(stub, kind: kind, index: 1, meta: ["page": 1, "per_page": 1, "total_pages": 3])
        for index in 2...Self.scriptLength {
            try Self.enqueue(stub, kind: kind, index: index, meta: ["per_page": 1, "total_pages": 3])
        }
        let client = try Self.makeClient(stub)
        var rows = 0
        let lines = try await Self.capturingStops {
            rows = try await kind.list(client, page: nil)
        }
        #expect(stub.recordedRequests.count == 2)
        #expect(rows == 1)
        #expect(lines.count == 1)
        let line = try #require(lines.first)
        #expect(line.contains("requested page 2"))
        #expect(line.contains("received page missing"))
        Self.expectClean(line)
    }

    @Test("A growing total stops after 100 follow-ups", arguments: ListKind.allCases)
    func growingTotal(kind: ListKind) async throws {
        let stub = StubURLProtocol.Session()
        for index in 1...Self.scriptLength {
            try Self.enqueue(stub, kind: kind, index: index, meta: ["page": index, "per_page": 1, "total_pages": index + 1])
        }
        let client = try Self.makeClient(stub)
        var rows = 0
        let lines = try await Self.capturingStops {
            rows = try await kind.list(client, page: nil)
        }
        #expect(stub.recordedRequests.count == 101)
        #expect(rows == 101)
        #expect(lines.count == 1)
        let line = try #require(lines.first)
        #expect(line.contains("requested page 102"))
        #expect(line.contains("received page 101"))
    }

    @Test("A correct server is read to the end with no log line", arguments: ListKind.allCases)
    func correctServer(kind: ListKind) async throws {
        let stub = StubURLProtocol.Session()
        for index in 1...3 {
            try Self.enqueue(stub, kind: kind, index: index, meta: ["page": index, "per_page": 1, "total_pages": 3])
        }
        let client = try Self.makeClient(stub)
        var rows = 0
        let lines = try await Self.capturingStops {
            rows = try await kind.list(client, page: nil)
        }
        #expect(stub.recordedRequests.count == 3)
        #expect(rows == 3)
        #expect(lines.isEmpty)
    }

    @Test("A total of exactly 101 pages finishes with no log line", arguments: ListKind.allCases)
    func lastAllowedFollowUpIsTheLastPage(kind: ListKind) async throws {
        let stub = StubURLProtocol.Session()
        for index in 1...Self.scriptLength {
            try Self.enqueue(stub, kind: kind, index: index, meta: ["page": index, "per_page": 1, "total_pages": 101])
        }
        let client = try Self.makeClient(stub)
        var rows = 0
        let lines = try await Self.capturingStops {
            rows = try await kind.list(client, page: nil)
        }
        #expect(stub.recordedRequests.count == 101)
        #expect(rows == 101)
        #expect(lines.isEmpty)
    }

    @Test("An explicit page is one request", arguments: ListKind.allCases)
    func explicitPage(kind: ListKind) async throws {
        let stub = StubURLProtocol.Session()
        try Self.enqueue(stub, kind: kind, index: 2, meta: ["page": 2, "per_page": 1, "total_pages": 3])
        let client = try Self.makeClient(stub)
        var rows = 0
        let lines = try await Self.capturingStops {
            rows = try await kind.list(client, page: 2)
        }
        #expect(stub.recordedRequests.count == 1)
        #expect(rows == 1)
        #expect(lines.isEmpty)
    }

    @Test("A first response without meta.page is read as page one", arguments: ListKind.allCases)
    func firstResponseWithoutPage(kind: ListKind) async throws {
        let stub = StubURLProtocol.Session()
        try Self.enqueue(stub, kind: kind, index: 1, meta: ["per_page": 1, "total_pages": 2])
        try Self.enqueue(stub, kind: kind, index: 2, meta: ["page": 2, "per_page": 1, "total_pages": 2])
        let client = try Self.makeClient(stub)
        var rows = 0
        let lines = try await Self.capturingStops {
            rows = try await kind.list(client, page: nil)
        }
        #expect(stub.recordedRequests.count == 2)
        #expect(rows == 2)
        #expect(lines.isEmpty)
    }
}
