import SwiftUI
import Testing
@testable import SwiftlyFeedbackKit

/// The vote count's colours belong to the host. The SDK computes none, so a host's look only
/// changes when it asks (FEEDBACK01 G9).
@Suite("Vote capsule count colours")
@MainActor
struct VoteCountThemeTests {
    @Test("By default the count is white on a voted capsule and the tint on an unvoted one")
    func defaultsKeepTheExistingLook() {
        let theme = SwiftlyFeedbackTheme()
        #expect(theme.voteCountOnPrimaryColor.resolve(for: .light) == .white)
        #expect(theme.voteCountOnPrimaryColor.resolve(for: .dark) == .white)
        #expect(theme.voteCountColor == nil)
    }

    @Test("A host's colours are kept for each scheme")
    func hostColoursApply() {
        let theme = SwiftlyFeedbackTheme()
        theme.voteCountOnPrimaryColor = .adaptive(light: .black, dark: .white)
        theme.voteCountColor = .color(.primary)
        #expect(theme.voteCountOnPrimaryColor.resolve(for: .light) == .black)
        #expect(theme.voteCountOnPrimaryColor.resolve(for: .dark) == .white)
        #expect(theme.voteCountColor?.resolve(for: .light) == .primary)
    }
}
