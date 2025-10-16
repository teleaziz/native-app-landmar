/*
A view that shows featured memes and other memes in groups.
*/

import SwiftUI

/// A view that shows featured memes and other memes in groups.
struct MemesView: View {
    @Environment(MemeData.self) private var memeData
    
    var body: some View {
        @Bindable var memeData = memeData

        ScrollView(showsIndicators: false) {
            if memeData.isLoading {
                VStack {
                    ProgressView()
                        .padding()
                    Text("Loading memes...")
                        .font(.headline)
                        .foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(.top, 100)
            } else if let errorMessage = memeData.errorMessage {
                VStack {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.largeTitle)
                        .foregroundColor(.orange)
                    Text(errorMessage)
                        .font(.headline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(.top, 100)
            } else {
                LazyVStack(alignment: .leading, spacing: Constants.standardPadding) {
                    if let featuredMeme = memeData.featuredMeme {
                        MemeFeaturedItemView(meme: featuredMeme)
                            .flexibleHeaderContent()
                    }
                    
                    let chunkedMemes = memeData.memes.chunked(into: 10)
                    
                    ForEach(Array(chunkedMemes.enumerated()), id: \.offset) { index, memeGroup in
                        Group {
                            SectionTitleView(title: "Meme Collection \(index + 1)")
                            MemeHorizontalListView(memeList: memeGroup)
                                .containerRelativeFrame(.vertical) { height, axis in
                                    let proposedHeight = height * Constants.landmarkListPercentOfHeight
                                    if proposedHeight > Constants.landmarkListMinimumHeight {
                                        return proposedHeight
                                    }
                                    return Constants.landmarkListMinimumHeight
                                }
                        }
                    }
                }
            }
        }
        .flexibleHeaderScrollView()
        .ignoresSafeArea(.keyboard)
        .ignoresSafeArea(edges: .top)
        .toolbar(removing: .title)
    }
}

private struct SectionTitleView: View {
    var title: String
    
    var body: some View {
        Text(title)
            .font(.title2)
            .bold()
            .padding(.top, Constants.titleTopPadding)
            .padding(.bottom, Constants.titleBottomPadding)
            .padding(.leading, Constants.leadingContentInset)
    }
}

extension Array {
    func chunked(into size: Int) -> [[Element]] {
        return stride(from: 0, to: count, by: size).map {
            Array(self[$0..<Swift.min($0 + size, count)])
        }
    }
}

#Preview {
    @Previewable @State var memeData = MemeData()
    
    MemesView()
        .environment(memeData)
        .onGeometryChange(for: CGSize.self) { geometry in
            geometry.size
        } action: {
            memeData.windowSize = $0
        }
}
