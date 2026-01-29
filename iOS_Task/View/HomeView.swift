//
//  HomeView.swift
//  iOS_Task
//
//  Created by Aya Emam on 28/01/2026.
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var authViewModel: AuthViewModel 
    var body: some View {
        TabView {
            FirstTabView(authViewModel: authViewModel)
                .tabItem {
                    Label(NSLocalizedString("home", comment: "Home tab title"), systemImage: "house")
                }.foregroundColor(.orange)
            
            SecondTabView(authViewModel: authViewModel)
                .tabItem {
                    Label(NSLocalizedString("posts", comment: "Posts tab title"), systemImage: "list.bullet")
                }.foregroundColor(.orange)
        }
    }
}
