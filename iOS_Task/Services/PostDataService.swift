//
//  PostDataService.swift
//  iOS_Task
//
//  Created by Aya Emam on 29/01/2026.
//

import Foundation

struct PostDataService {

    func fetchPosts(completion: @escaping (Result<[Post], Error>) -> Void) {

        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts") else { return }

        URLSession.shared.dataTask(with: url) { data, _, error in

            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else { return }

            do {
                let posts = try JSONDecoder().decode([Post].self, from: data)
                completion(.success(posts))
            } catch {
                completion(.failure(error))
            }

        }.resume()
    }
}
