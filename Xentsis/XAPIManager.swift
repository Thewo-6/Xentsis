//
//  XAPIManager.swift
//  Xentsis
//
//  Created by Max Ally Wolf THERESIAS on 2026/3/31.
//

import Foundation

class XAPIManager {
    static let shared = XAPIManager()
    
    private let consumerKey: String
    private let consumerSecret: String
    private var accessToken: String
    private var tweetCount = 100
    
    init() {
        // Load credentials from Secrets.plist
        guard let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist"),
              let data = try? Data(contentsOf: url),
              let plist = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil) as? [String: String] else {
            fatalError("Failed to load Secrets.plist")
        }
        
        guard let key = plist["API Key"],
              let bearerToken = plist["Bearer Token"],
              let secret = plist["API Secret"] else {
            fatalError("Missing API credentials in Secrets.plist")
        }
        
        self.consumerKey = key
        self.consumerSecret = secret
        self.accessToken = bearerToken
    }
    
    /// Fetch tweets matching a search query (X API v2)
    func searchTweets(query: String) async throws -> [Tweet] {
        
        // Add language filter for English posts only
        let filteredQuery = "\(query) lang:en"
        
        // X API v2 endpoint - use URLComponents to properly handle query encoding
        var components = URLComponents(string: "https://api.twitter.com/2/tweets/search/recent")!
        components.queryItems = [
            URLQueryItem(name: "query", value: filteredQuery),
            URLQueryItem(name: "max_results", value: String(tweetCount)),
            URLQueryItem(name: "tweet.fields", value: "created_at,author_id"),
            URLQueryItem(name: "expansions", value: "author_id"),
            URLQueryItem(name: "user.fields", value: "username")
        ]
        
        guard let url = components.url else {
            throw APIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.serverError
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw APIError.serverError
        }
        
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        do {
            let searchResult = try decoder.decode(XSearchResponse.self, from: data)
            return searchResult.data ?? []
        } catch {
            print("Decoding error: \(error)")
            throw APIError.decodingError
        }
    }
    
}

// MARK: - Models

struct XSearchResponse: Codable {
    let data: [Tweet]?
    let meta: SearchMeta?
}

struct SearchMeta: Codable {
    let result_count: Int?
    let newest_id: String?
    let oldest_id: String?
}

struct Tweet: Codable {
    let id: String
    let text: String
    let created_at: Date?
    let author_id: String?
}

enum APIError: Error {
    case invalidURL
    case authenticationFailed
    case serverError
    case decodingError
}
