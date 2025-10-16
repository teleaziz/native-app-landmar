/*
A class the app uses to store and manage meme data.
*/

import Foundation
import SwiftUI

/// A class the app uses to store and manage meme data.
@Observable @MainActor
class MemeData {
    var memes: [Meme] = []
    var featuredMeme: Meme?
    var selectedMeme: Meme? = nil
    var isLoading: Bool = false
    var errorMessage: String?
    
    var memesById: [String: Meme] = [:]
    
    var windowSize: CGSize = .zero
    
    init() {
        Task {
            await loadMemes()
        }
    }
    
    func loadMemes() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let fetchedMemes = try await MemeService.shared.fetchMemes()
            
            await MainActor.run {
                self.memes = fetchedMemes
                
                for meme in fetchedMemes {
                    memesById[meme.id] = meme
                }
                
                if let firstMeme = fetchedMemes.first {
                    featuredMeme = firstMeme
                }
                
                isLoading = false
            }
        } catch {
            await MainActor.run {
                self.errorMessage = "Failed to load memes: \(error.localizedDescription)"
                self.isLoading = false
            }
            print("Error loading memes: \(error)")
        }
    }
}
