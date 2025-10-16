/*
A view that establishes navigation for the memes app.
*/

import SwiftUI

/// A view that establishes navigation for the memes app.
struct MemesSplitView: View {
    @Environment(MemeData.self) var memeData

    var body: some View {
        @Bindable var memeData = memeData

        NavigationStack {
            MemesView()
                .navigationTitle("Memes")
                .navigationBarTitleDisplayMode(.large)
                .environment(\.windowSize, memeData.windowSize)
        }
    }
}

#Preview {
    @Previewable @State var memeData = MemeData()

    MemesSplitView()
        .environment(memeData)
        .onGeometryChange(for: CGSize.self) { geometry in
            geometry.size
        } action: {
            memeData.windowSize = $0
        }
}
