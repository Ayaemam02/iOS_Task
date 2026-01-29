//
//  PostCacheManager.swift
//  iOS_Task
//
//  Created by Aya Emam on 29/01/2026.
//

import Foundation

struct PostCacheManager {

    private static let key = "cachedPosts"

    static func save(_ posts: [Post]) {
        if let data = try? JSONEncoder().encode(posts) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    static func load() -> [Post] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let posts = try? JSONDecoder().decode([Post].self, from: data)
        else {
            return []
        }
        return posts
    }
}
