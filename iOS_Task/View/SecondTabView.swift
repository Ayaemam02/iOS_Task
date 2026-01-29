//
//  SecondTabView.swift
//  iOS_Task
//
//  Created by Aya Emam on 28/01/2026.
//

import SwiftUI

struct SecondTabView: View {
    @StateObject private var viewModel = PostViewModel()
    @StateObject var authViewModel: AuthViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                if viewModel.showOfflineMessage {
                    Text(NSLocalizedString("offline_message", comment: "offline"))
                        .foregroundColor(.orange)
                        .font(.caption)
                        .padding(.vertical, 4)
                        .frame(maxWidth: .infinity)
                        .background(Color.yellow.opacity(0.2))
                }

                if viewModel.isLoading {
                    Spacer()
                    ProgressView(NSLocalizedString("loading", comment: "Loading"))
                    Spacer()
                } else {
                    List(viewModel.posts) { post in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(post.title)
                                .font(.headline)
                            
                            Text(post.body)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 4)
                    }
                    .listStyle(PlainListStyle())
                }
            }
            .navigationTitle(NSLocalizedString("posts", comment: "Posts title"))
            .navigationBarBackButtonHidden(true)
            .navigationBarItems(trailing:
                NavigationLink(destination: SettingsView(authViewModel: authViewModel)) {
                Image(systemName: "gearshape").foregroundColor(.orange)
                }
            )
            .onAppear {
                viewModel.loadPosts()
            }
        }
    }
}
