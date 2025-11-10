//
//  SteamGridDB.swift
//  SteamGridDBSwiftAPI
//
//  Created by 256 Arts on 2025-11-10.
//

import Foundation

public class SteamGridDB {
    
    public init(apiKey: String) {
        self.apiKey = apiKey
    }
    
    public var includeAdultContent = false
    public var includeHumor = false
    
    public func game(id: Int) async throws -> Game {
        try await fetch(GameResult.self, from: "/games/id/\(id)", queryItems: []).data
    }
    
    public func game(platform: Platform, platformID: String) async throws -> Game {
        try await fetch(GameResult.self, from: "/games/\(platform.rawValue)/\(platformID)", queryItems: []).data
    }
    
    public func grids(for gameID: Int, styles: [GridStyle]? = nil, dimensions: [GridDimensions]? = nil, limit: Int? = nil, page: Int? = nil) async throws -> [Image] {
        var queryItems = makeQueryItems(mimeTypes: [.png, .jpeg], limit: limit, page: page)
        if let styles {
            queryItems.append(.init(name: "styles", value: styles.map({ $0.rawValue }).joined(separator: ",")))
        }
        if let dimensions {
            queryItems.append(.init(name: "dimensions", value: dimensions.map({ $0.rawValue }).joined(separator: ",")))
        }
        return try await fetch(ImageResult.self, from: "/grids/game/\(gameID)", queryItems: queryItems).data
    }
    
    public func heroes(for gameID: Int, styles: [HeroStyle]? = nil, dimensions: [HeroDimensions]? = nil, limit: Int? = nil, page: Int? = nil) async throws -> [Image] {
        var queryItems = makeQueryItems(mimeTypes: [.png, .jpeg], limit: limit, page: page)
        if let styles {
            queryItems.append(.init(name: "styles", value: styles.map({ $0.rawValue }).joined(separator: ",")))
        }
        if let dimensions {
            queryItems.append(.init(name: "dimensions", value: dimensions.map({ $0.rawValue }).joined(separator: ",")))
        }
        return try await fetch(ImageResult.self, from: "/heroes/game/\(gameID)", queryItems: queryItems).data
    }
    
    public func logos(for gameID: Int, styles: [LogoStyle]? = nil, limit: Int? = nil, page: Int? = nil) async throws -> [Image] {
        var queryItems = makeQueryItems(mimeTypes: [.png], limit: limit, page: page)
        if let styles {
            queryItems.append(.init(name: "styles", value: styles.map({ $0.rawValue }).joined(separator: ",")))
        }
        return try await fetch(ImageResult.self, from: "/logos/game/\(gameID)", queryItems: queryItems).data
    }
    
    public func icons(for gameID: Int, styles: [IconStyle]? = nil, dimensions: [IconDimension]? = nil, limit: Int? = nil, page: Int? = nil) async throws -> [Image] {
        var queryItems = makeQueryItems(mimeTypes: [.png], limit: limit, page: page)
        if let styles {
            queryItems.append(.init(name: "styles", value: styles.map({ $0.rawValue }).joined(separator: ",")))
        }
        if let dimensions {
            queryItems.append(.init(name: "dimensions", value: dimensions.map({ $0.rawValue }).joined(separator: ",")))
        }
        return try await fetch(ImageResult.self, from: "/icons/game/\(gameID)", queryItems: queryItems).data
    }
    
    public func search(query: String) async throws -> [Game] {
        let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? query
        return try await fetch(SearchResult.self, from: "/search/autocomplete/\(encoded)", queryItems: []).data
    }
    
    let apiKey: String
    let baseURL = "https://www.steamgriddb.com/api/v2"
    let decoder = JSONDecoder()
    
    func makeQueryItems(mimeTypes: [MimeType], limit: Int?, page: Int?) -> [URLQueryItem] {
        var queryItems = [
            URLQueryItem(name: "mimes", value: mimeTypes.map({ $0.rawValue }).joined(separator: ","))
        ]
        if includeAdultContent {
            queryItems.append(.init(name: "nsfw", value: "any"))
        }
        if includeHumor {
            queryItems.append(.init(name: "humor", value: "any"))
        }
        if let limit {
            queryItems.append(.init(name: "limit", value: "\(limit)"))
        }
        if let page {
            queryItems.append(.init(name: "page", value: "\(page)"))
        }
        return queryItems
    }
    
    func fetch<T: Decodable>(_ type: T.Type, from path: String, queryItems: [URLQueryItem]) async throws -> T {
        var url = URL(string: baseURL + path)!
        url.append(queryItems: queryItems)
        var request = URLRequest(url: url)
        request.addValue("Bearer " + apiKey, forHTTPHeaderField: "Authorization")
        let (data, _) = try await URLSession.shared.data(for: request)
        return try decoder.decode(T.self, from: data)
    }
    
}
