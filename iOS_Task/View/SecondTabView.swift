//
//  SecondTabView.swift
//  iOS_Task
//
//  Created by Aya Emam on 28/01/2026.
//

import SwiftUI

struct SecondTabView: View {
    @StateObject private var viewModel = PostViewModel()

    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                } else {
                    List(viewModel.posts) { post in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(post.title)
                                .font(.headline)
                            
                            Text(post.body)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                }
            }
            .navigationTitle("Posts")
            .onAppear {
                viewModel.loadPosts()
            }
        }
    }
}

//#Preview {
//    SecondTabView()
//}
