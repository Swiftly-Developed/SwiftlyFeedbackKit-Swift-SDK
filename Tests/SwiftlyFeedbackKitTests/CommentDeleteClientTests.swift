import Foundation
import Testing
@testable import SwiftlyFeedbackKit

/// `DELETE /feedbacks/:id/comments/:commentId` answers 204 with an empty body. The key with
/// `X-User-Id` deletes that user's own non-admin comment.
@Suite("Comment delete")
struct CommentDeleteClientTests {
    private static func makeClient(stub: StubURLProtocol.Session) -> SwiftlyFeedback {
        SwiftlyFeedback(
            apiKey: "sf_test_stub_key_not_a_credential",
            userId: "comment-owner",
            baseURL: URL(string: "https://stub.invalid/api/v1")!,
            session: stub.urlSession
        )
    }

    @Test("An empty 204 returns, and the request names the comment and its author")
    func deleteSendsTheRoute() async throws {
        let stub = StubURLProtocol.Session()
        stub.enqueueResponse(data: Data(), statusCode: 204, headers: [:])
        let feedbackId = UUID()
        let commentId = UUID()

        try await Self.makeClient(stub: stub).deleteComment(commentId, from: feedbackId)

        let request = try #require(stub.recordedRequests.first)
        #expect(request.method == "DELETE")
        #expect(request.path == "/api/v1/feedbacks/\(feedbackId)/comments/\(commentId)")
        #expect(request.header("X-API-Key") == "sf_test_stub_key_not_a_credential")
        #expect(request.header("X-User-Id") == "comment-owner")
    }

    @Test("A refusal reaches the caller with the server's reason")
    func refusalThrows() async {
        let stub = StubURLProtocol.Session()
        stub.enqueueResponse(data: Data(#"{"error":true,"reason":"You can only delete your own comments"}"#.utf8), statusCode: 403)

        await #expect(throws: SwiftlyFeedbackError.forbidden(message: "You can only delete your own comments")) {
            try await Self.makeClient(stub: stub).deleteComment(UUID(), from: UUID())
        }
    }
}
