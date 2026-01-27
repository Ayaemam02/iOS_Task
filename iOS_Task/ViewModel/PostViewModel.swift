//
//  PostViewModel.swift
//  iOS_Task
//
//  Created by Aya Emam on 29/01/2026.
//

import Foundation

class PostViewModel: ObservableObject {

    @Published var posts: [Post] = []
    @Published var isLoading = false
    @Published var showOfflineMessage = false

    private let service = PostDataService()
    private let networkMonitor = NetworkMonitor()

    func loadPosts() {
        isLoading = true

        if networkMonitor.isConnected {
            service.fetchPosts { [weak self] result in
                DispatchQueue.main.async {
                    self?.isLoading = false
                    switch result {
                    case .success(let posts):
                        self?.posts = posts
                        PostCacheManager.save(posts)
                        self?.showOfflineMessage = false

                    case .failure:
                        self?.loadOfflineData()
                    }
                }
            }
        } else {
            loadOfflineData()
        }
    }

    private func loadOfflineData() {
        posts = PostCacheManager.load()
        showOfflineMessage = true
        isLoading = false
    }
}
