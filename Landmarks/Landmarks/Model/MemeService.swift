/*
Service to fetch memes from Imgflip API.
*/

import Foundation

/// Service class to fetch memes from Imgflip API
@MainActor
class MemeService {
    static let shared = MemeService()
    
    private let apiURL = "https://api.imgflip.com/get_memes"
    
    private init() {}
    
    /// Fetch memes from Imgflip API
    func fetchMemes() async throws -> [Meme] {
        guard let url = URL(string: apiURL) else {
            throw MemeServiceError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw MemeServiceError.invalidResponse
        }
        
        let decoder = JSONDecoder()
        let imgflipResponse = try decoder.decode(ImgflipResponse.self, from: data)
        
        guard imgflipResponse.success else {
            throw MemeServiceError.apiError
        }
        
        return imgflipResponse.data.memes
    }
}

enum MemeServiceError: Error {
    case invalidURL
    case invalidResponse
    case apiError
}
