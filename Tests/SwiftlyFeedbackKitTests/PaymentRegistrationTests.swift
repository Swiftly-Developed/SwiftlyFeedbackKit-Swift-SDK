import Foundation
import Testing
@testable import SwiftlyFeedbackKit

/// `registerPayment` reports the outcome of `POST /users/register`. The fire-and-forget
/// `updateUser(payment:)` keeps its signature, so existing hosts compile unchanged.
@Suite("Payment registration")
struct PaymentRegistrationTests {
    private static func makeClient(stub: StubURLProtocol.Session) -> SwiftlyFeedback {
        SwiftlyFeedback(
            apiKey: "sf_test_stub_key_not_a_credential",
            userId: "user-under-test",
            baseURL: URL(string: "https://stub.invalid/api/v1")!,
            session: stub.urlSession
        )
    }

    private static let accepted = Data(
        #"{"id":"99999999-9999-4999-8999-999999999999","user_id":"user-under-test","mrr":10}"#.utf8
    )

    @Test("A stored payment returns, and the body carries the normalized MRR")
    func storedPaymentReturns() async throws {
        let stub = StubURLProtocol.Session()
        stub.enqueueResponse(data: Self.accepted)

        try await Self.makeClient(stub: stub).registerMRR(10)

        let request = try #require(stub.recordedRequests.first)
        #expect(request.method == "POST")
        #expect(request.path == "/api/v1/users/register")
        let body = try #require(request.body)
        let json = try #require(try JSONSerialization.jsonObject(with: body) as? [String: Any])
        #expect(json["mrr"] as? Double == 10)
    }

    @Test("A 401 is thrown, not treated as stored")
    func unauthorizedThrows() async {
        let stub = StubURLProtocol.Session()
        stub.enqueueResponse(data: Data(#"{"error":true,"reason":"Invalid API key"}"#.utf8), statusCode: 401)

        await #expect(throws: SwiftlyFeedbackError.invalidApiKey) {
            try await Self.makeClient(stub: stub).registerMRR(10)
        }
    }

    @Test("A 400 is thrown with the server's reason")
    func badRequestThrows() async {
        let stub = StubURLProtocol.Session()
        stub.enqueueResponse(data: Data(#"{"error":true,"reason":"userId must not be empty"}"#.utf8), statusCode: 400)

        await #expect(throws: SwiftlyFeedbackError.badRequest(message: "userId must not be empty")) {
            try await Self.makeClient(stub: stub).registerMRR(10)
        }
    }

    /// Both spellings a host can already have written must keep compiling.
    @Test("The fire-and-forget calls keep their signatures")
    func existingSignaturesCompile() {
        let update: (SwiftlyFeedback.Payment) -> Void = SwiftlyFeedback.updateUser(payment:)
        let clear: () -> Void = SwiftlyFeedback.clearUserPayment
        _ = (update, clear)
    }
}
