/*
A view that shows the featured meme with a large image.
*/

import SwiftUI

/// A view that shows the featured meme with a large image.
struct MemeFeaturedItemView: View {
    let meme: Meme

    var body: some View {
        AsyncImage(url: URL(string: meme.url)) { phase in
            switch phase {
            case .empty:
                ProgressView()
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            case .failure:
                Image(systemName: "photo")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(.gray)
            @unknown default:
                EmptyView()
            }
        }
        .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
        .clipped()
        .backgroundExtensionEffect()
        .overlay(alignment: .bottom) {
            VStack {
                Text("Featured Meme")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .opacity(0.8)
                Text(meme.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal)
                    .multilineTextAlignment(.center)
            }
            .padding([.bottom], Constants.learnMoreBottomPadding)
        }
    }
}

#Preview {
    let sampleMeme = Meme(
        id: "181913649",
        name: "Drake Hotline Bling",
        url: "https://i.imgflip.com/30b1gx.jpg",
        width: 1200,
        height: 1200,
        boxCount: 2
    )

    MemeFeaturedItemView(meme: sampleMeme)
        .frame(height: 400.0)
}
