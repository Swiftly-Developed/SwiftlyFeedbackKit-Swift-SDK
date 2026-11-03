import Testing
@testable import SwiftlyFeedbackKit

/// Where the moderation contact sits. Rows scroll under anything pinned below the list, so a
/// list of rows carries the contact as its last row and only a screen with no rows pins it.
@Suite("Board contact footer")
struct BoardContactFooterTests {

    @Test("A populated list does not pin the footer over its rows")
    func populatedDoesNotPin() {
        #expect(!FeedbackListView.pinsContactFooter(state: .loaded([]), branch: .populated))
    }

    @Test("The loading skeleton does not pin the footer over its rows")
    func skeletonDoesNotPin() {
        #expect(!FeedbackListView.pinsContactFooter(state: .idle, branch: .populated))
        #expect(!FeedbackListView.pinsContactFooter(state: .loading, branch: .populated))
    }

    @Test("Screens with no rows keep the contact on screen")
    func rowlessScreensPin() {
        #expect(FeedbackListView.pinsContactFooter(state: .failed(message: "x"), branch: .populated))
        for branch in [FeedbackListBranch.projectEmpty, .filteredEmpty, .searchEmpty] {
            #expect(FeedbackListView.pinsContactFooter(state: .loaded([]), branch: branch))
        }
    }

    @Test("A blank address publishes nothing, and an address is trimmed")
    func destination() {
        #expect(BoardContactFooter.destination(for: "  \n") == nil)
        #expect(BoardContactFooter.destination(for: " a@b.co ")?.absoluteString == "mailto:a@b.co")
    }
}
