import SwiftUI

/// The footer as the last row of a populated list: it scrolls with the rows and never covers
/// one. The list clears the bar below it, so the end of the list stays whole above a tab bar.
struct BoardContactFooterRow: View {
    let address: String

    var body: some View {
        if BoardContactFooter.destination(for: address) != nil {
            BoardContactFooter(address: address)
                .listRowBackground(Color.clear)
                .listRowSeparator(.hidden)
        }
    }
}
