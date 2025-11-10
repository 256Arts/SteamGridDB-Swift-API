//
//  Decodables.swift
//  SteamGridDBSwiftAPI
//
//  Created by 256 Arts on 2025-11-09.
//

import Foundation

public struct Game: Decodable, Identifiable {
    public let id: Int
    public let name: String
    public let verified: Bool
}

public struct Image: Decodable, Identifiable {
    public let id: Int
    public let score: Int
    public let style: String
    public let url: String
    public let thumb: String
    public let tags: [String]
}

// MARK: Private

struct GameResult: Decodable {
    let success: Bool
    let data: Game
}

struct ImageResult: Decodable {
    let success: Bool
    let data: [Image]
}

struct SearchResult: Decodable {
    let success: Bool
    let data: [Game]
}
