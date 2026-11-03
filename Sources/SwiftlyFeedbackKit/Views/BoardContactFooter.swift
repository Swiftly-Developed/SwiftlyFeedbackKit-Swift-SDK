import SwiftUI

/// The board's published contact for reporting objectionable content.
struct BoardContactFooter: View {
    let address: String

    /// Where the contact link goes; nil when the board publishes no usable address, and then
    /// the footer draws nothing.
    static func destination(for address: String) -> URL? {
        let trimmed = address.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : URL(string: "mailto:\(trimmed)")
    }

    var body: some View {
        if let url = Self.destination(for: address) {
            content(url: url)
                .multilineTextAlignment(.center)
                .font(.footnote)
                .foregroundStyle(Color.primary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .padding(.horizontal, 16)
        }
    }

    private var shownAddress: String {
        address.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// One element for assistive technology, which reads the sentence: an address alone is not
    /// a readable label. In a list row only the address opens Mail, not a tap anywhere in the row.
    @ViewBuilder
    private func content(url: URL) -> some View {
        #if os(macOS)
        // AppKit names a link inside text by its address, so the link wraps the text instead.
        Link(destination: url) {
            VStack(spacing: 2) {
                Text(String(localized: .moderationContactPrompt))
                Text(shownAddress).underline()
            }
        }
        .buttonStyle(.plain)
        #else
        // One text. Separate texts in a list row fail the Dynamic Type audit, in or out of a link.
        Text(sentence(url: url))
        #endif
    }

    #if !os(macOS)
    private func sentence(url: URL) -> AttributedString {
        var link = AttributedString(shownAddress)
        link.link = url
        link.underlineStyle = .single
        return AttributedString(String(localized: .moderationContactPrompt) + " ") + link
    }
    #endif
}
