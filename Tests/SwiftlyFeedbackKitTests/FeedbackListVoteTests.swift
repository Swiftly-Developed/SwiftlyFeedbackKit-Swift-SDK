import Foundation
import Testing
@testable import SwiftlyFeedbackKit

/// A vote cast from a list row lands on that row once: the count and the voted state are the
/// server's answer, written onto the loaded item, with no reload behind it.
///
/// The list used to discard the vote response and reload. A server whose list read lagged the
/// vote, or the Admin's demo stub, put the old count straight back, so voting from the list
/// looked like it did nothing while the detail screen, which applies the response, worked.
@Suite("Feedback list vote")
@MainActor
struct FeedbackListVoteTests {
    private static let baseURL = URL(string: "https://stub.invalid/api/v1")!

    private static func makeViewModel(stub: StubURLProtocol.Session, items: [Feedback]) async throws -> FeedbackListViewModel {
        let sf = SwiftlyFeedback(
            apiKey: "sf_test_stub_key_not_a_credential",
            userId: "user-under-test",
            baseURL: baseURL,
            session: stub.urlSession
        )
        stub.enqueueResponse(data: try WireCoding.makeEncoder().encode(items))
        let viewModel = FeedbackListViewModel(swiftlyFeedback: sf)
        await viewModel.loadFeedback()
        return viewModel
    }

    private static func voteResponse(_ result: VoteResult) throws -> Data {
        try WireCoding.makeEncoder().encode(result)
    }

    @Test("Unvoting from a row writes the server's count once and does not reload")
    func unvoteUpdatesTheRowOnce() async throws {
        let stub = StubURLProtocol.Session()
        let voted = FeedbackFixtures.make(voteCount: 41, hasVoted: true)
        let other = FeedbackFixtures.make(voteCount: 9, hasVoted: true)
        let viewModel = try await Self.makeViewModel(stub: stub, items: [voted, other])

        stub.enqueueResponse(data: try Self.voteResponse(VoteResult(feedbackId: voted.id, voteCount: 40, hasVoted: false)))
        await viewModel.submitVote(for: voted.id, email: nil, notify: false)

        let row = try #require(viewModel.feedbackItems.first { $0.id == voted.id })
        #expect(row.voteCount == 40)
        #expect(row.hasVoted == false)
        #expect(viewModel.feedbackItems.first { $0.id == other.id } == other)
        #expect(stub.recordedRequests.map(\.method) == ["GET", "DELETE"])
        #expect(viewModel.showingError == false)
    }

    @Test("Voting from a row writes the server's count once and does not reload")
    func voteUpdatesTheRowOnce() async throws {
        let stub = StubURLProtocol.Session()
        let unvoted = FeedbackFixtures.make(voteCount: 40, hasVoted: false)
        let viewModel = try await Self.makeViewModel(stub: stub, items: [unvoted])

        stub.enqueueResponse(data: try Self.voteResponse(VoteResult(feedbackId: unvoted.id, voteCount: 41, hasVoted: true)))
        await viewModel.submitVote(for: unvoted.id, email: nil, notify: false)

        let row = try #require(viewModel.feedbackItems.first)
        #expect(row.voteCount == 41)
        #expect(row.hasVoted)
        #expect(stub.recordedRequests.map(\.method) == ["GET", "POST"])
        #expect(viewModel.showingError == false)
    }

    @Test("The count is the server's, so a repeated answer cannot count twice")
    func repeatedAnswerDoesNotDoubleCount() async throws {
        let stub = StubURLProtocol.Session()
        let unvoted = FeedbackFixtures.make(voteCount: 40, hasVoted: false)
        let viewModel = try await Self.makeViewModel(stub: stub, items: [unvoted])
        let answer = VoteResult(feedbackId: unvoted.id, voteCount: 41, hasVoted: true)

        stub.enqueueResponse(data: try Self.voteResponse(answer))
        await viewModel.submitVote(for: unvoted.id, email: nil, notify: false)
        // A second submit for the same row while it already reads voted is an unvote; the
        // server answers with its own count, which the row takes as is.
        stub.enqueueResponse(data: try Self.voteResponse(VoteResult(feedbackId: unvoted.id, voteCount: 40, hasVoted: false)))
        await viewModel.submitVote(for: unvoted.id, email: nil, notify: false)

        let row = try #require(viewModel.feedbackItems.first)
        #expect(row.voteCount == 40)
        #expect(row.hasVoted == false)
        #expect(stub.recordedRequests.map(\.method) == ["GET", "POST", "DELETE"])
    }

    @Test("A second tap while the vote is in flight sends nothing")
    func secondTapIsIgnoredWhileInFlight() async throws {
        let stub = StubURLProtocol.Session()
        let unvoted = FeedbackFixtures.make(voteCount: 40, hasVoted: false)
        let viewModel = try await Self.makeViewModel(stub: stub, items: [unvoted])

        stub.enqueueResponse(data: try Self.voteResponse(VoteResult(feedbackId: unvoted.id, voteCount: 41, hasVoted: true)))
        // Scripted so an unguarded second request lands on the 409 rather than on the stub's
        // own "nothing scripted" failure.
        stub.enqueueResponse(data: Data(#"{"error":true,"reason":"Already voted"}"#.utf8), statusCode: 409)
        async let first: Void = viewModel.submitVote(for: unvoted.id, email: nil, notify: false)
        async let second: Void = viewModel.submitVote(for: unvoted.id, email: nil, notify: false)
        _ = await (first, second)

        #expect(stub.recordedRequests.map(\.method) == ["GET", "POST"])
        #expect(viewModel.showingError == false)
        #expect(viewModel.feedbackItems.first?.voteCount == 41)
    }

    @Test("A different row can vote while another row's vote is in flight")
    func otherRowsStayEnabled() async throws {
        let stub = StubURLProtocol.Session()
        let one = FeedbackFixtures.make(voteCount: 1, hasVoted: false)
        let two = FeedbackFixtures.make(voteCount: 2, hasVoted: false)
        let viewModel = try await Self.makeViewModel(stub: stub, items: [one, two])
        let body = try Self.voteResponse(VoteResult(feedbackId: one.id, voteCount: 2, hasVoted: true))
        stub.enqueueResponse(data: body)
        stub.enqueueResponse(data: body)

        async let first: Void = viewModel.submitVote(for: one.id, email: nil, notify: false)
        async let second: Void = viewModel.submitVote(for: two.id, email: nil, notify: false)
        _ = await (first, second)

        #expect(stub.recordedRequests.map(\.method).filter { $0 == "POST" }.count == 2)
    }

    @Test("The row takes taps again once the request has finished")
    func inFlightClearsAfterFailure() async throws {
        let stub = StubURLProtocol.Session()
        let unvoted = FeedbackFixtures.make(voteCount: 40, hasVoted: false)
        let viewModel = try await Self.makeViewModel(stub: stub, items: [unvoted])

        stub.enqueueResponse(data: Data(#"{"error":true,"reason":"nope"}"#.utf8), statusCode: 400)
        await viewModel.submitVote(for: unvoted.id, email: nil, notify: false)
        #expect(viewModel.showingError)

        stub.enqueueResponse(data: try Self.voteResponse(VoteResult(feedbackId: unvoted.id, voteCount: 41, hasVoted: true)))
        await viewModel.submitVote(for: unvoted.id, email: nil, notify: false)
        #expect(viewModel.feedbackItems.first?.voteCount == 41)
    }

    @Test("A 409 refreshes the row and shows no error")
    func conflictRefreshesTheRow() async throws {
        let stub = StubURLProtocol.Session()
        let unvoted = FeedbackFixtures.make(voteCount: 40, hasVoted: false)
        let viewModel = try await Self.makeViewModel(stub: stub, items: [unvoted])

        stub.enqueueResponse(data: Data(#"{"error":true,"reason":"Already voted"}"#.utf8), statusCode: 409)
        let fresh = unvoted.applying(VoteResult(feedbackId: unvoted.id, voteCount: 41, hasVoted: true))
        stub.enqueueResponse(data: try WireCoding.makeEncoder().encode(fresh))
        await viewModel.submitVote(for: unvoted.id, email: nil, notify: false)

        let row = try #require(viewModel.feedbackItems.first)
        #expect(row.voteCount == 41)
        #expect(row.hasVoted)
        #expect(viewModel.showingError == false)
        #expect(stub.recordedRequests.map(\.method) == ["GET", "POST", "GET"])
        #expect(stub.recordedRequests.last?.path == "/api/v1/feedbacks/\(unvoted.id)")
    }

    @Test("A 409 whose refresh also fails shows the error")
    func conflictWithFailedRefreshShowsTheError() async throws {
        let stub = StubURLProtocol.Session()
        let unvoted = FeedbackFixtures.make(voteCount: 40, hasVoted: false)
        let viewModel = try await Self.makeViewModel(stub: stub, items: [unvoted])

        stub.enqueueResponse(data: Data(#"{"error":true,"reason":"Already voted"}"#.utf8), statusCode: 409)
        stub.enqueueResponse(data: Data(#"{"error":true,"reason":"boom"}"#.utf8), statusCode: 500)
        await viewModel.submitVote(for: unvoted.id, email: nil, notify: false)

        #expect(viewModel.showingError)
    }

    @Test("A vote keeps every other field of the row")
    func voteKeepsTheRestOfTheRow() {
        let original = Feedback(
            id: UUID(), title: "Dark mode", description: "Night reading", status: .approved,
            category: .improvement, userId: "author", userEmail: "a@example.com",
            voteCount: 7, hasVoted: false, commentCount: 3,
            createdAt: Date(timeIntervalSince1970: 100), updatedAt: Date(timeIntervalSince1970: 200),
            mergedIntoId: nil, mergedAt: nil, mergedFeedbackIds: [UUID()],
            rejectionReason: nil, isHiddenOverLimit: true
        )
        let updated = original.applying(VoteResult(feedbackId: original.id, voteCount: 8, hasVoted: true))

        #expect(updated.voteCount == 8)
        #expect(updated.hasVoted)
        #expect(updated == Feedback(
            id: original.id, title: original.title, description: original.description,
            status: original.status, category: original.category, userId: original.userId,
            userEmail: original.userEmail, voteCount: 8, hasVoted: true,
            commentCount: original.commentCount, createdAt: original.createdAt,
            updatedAt: original.updatedAt, mergedIntoId: original.mergedIntoId,
            mergedAt: original.mergedAt, mergedFeedbackIds: original.mergedFeedbackIds,
            rejectionReason: original.rejectionReason, isHiddenOverLimit: original.isHiddenOverLimit
        ))
    }
}

/// The detail screen's vote button has the same race as a list row.
@Suite("Feedback detail vote")
@MainActor
struct FeedbackDetailVoteTests {
    private static func makeViewModel(stub: StubURLProtocol.Session, feedback: Feedback) -> FeedbackDetailViewModel {
        let sf = SwiftlyFeedback(
            apiKey: "sf_test_stub_key_not_a_credential",
            userId: "user-under-test",
            baseURL: URL(string: "https://stub.invalid/api/v1")!,
            session: stub.urlSession
        )
        return FeedbackDetailViewModel(feedback: feedback, swiftlyFeedback: sf)
    }

    @Test("A second tap while the vote is in flight sends nothing")
    func secondTapIsIgnoredWhileInFlight() async throws {
        let stub = StubURLProtocol.Session()
        let unvoted = FeedbackFixtures.make(voteCount: 40, hasVoted: false)
        let viewModel = Self.makeViewModel(stub: stub, feedback: unvoted)
        let answer = VoteResult(feedbackId: unvoted.id, voteCount: 41, hasVoted: true)
        stub.enqueueResponse(data: try WireCoding.makeEncoder().encode(answer))
        stub.enqueueResponse(data: Data(#"{"error":true,"reason":"Already voted"}"#.utf8), statusCode: 409)

        async let first: Void = viewModel.submitVote(email: nil, notify: false)
        async let second: Void = viewModel.submitVote(email: nil, notify: false)
        _ = await (first, second)

        #expect(stub.recordedRequests.map(\.method) == ["POST"])
        #expect(viewModel.showingError == false)
        #expect(viewModel.currentFeedback.voteCount == 41)
    }

    @Test("A 409 refreshes the feedback and shows no error")
    func conflictRefreshes() async throws {
        let stub = StubURLProtocol.Session()
        let unvoted = FeedbackFixtures.make(voteCount: 40, hasVoted: false)
        let viewModel = Self.makeViewModel(stub: stub, feedback: unvoted)
        stub.enqueueResponse(data: Data(#"{"error":true,"reason":"Already voted"}"#.utf8), statusCode: 409)
        let fresh = unvoted.applying(VoteResult(feedbackId: unvoted.id, voteCount: 41, hasVoted: true))
        stub.enqueueResponse(data: try WireCoding.makeEncoder().encode(fresh))

        await viewModel.submitVote(email: nil, notify: false)

        #expect(viewModel.currentFeedback.voteCount == 41)
        #expect(viewModel.currentFeedback.hasVoted)
        #expect(viewModel.showingError == false)
    }
}
