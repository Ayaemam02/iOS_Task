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
                    Image(systemName: "house")
                    Text("Home")
                }
            
            SecondTabView()
                .tabItem {
                    Label("Posts", systemImage: "list.bullet")
                }
        }
    }
}
//import SwiftUI
//
//struct HomeView: View {
//    @ObservedObject var authViewModel: AuthViewModel
//
//    var body: some View {
//        TabView {
//            // Tab 1
//            NavigationView {
//                FirstTabView(authViewModel: authViewModel)
//                    .navigationTitle("Home")
//                    .navigationBarItems(trailing:
//                        NavigationLink(destination: SettingsView(authViewModel: authViewModel)) {
//                            Image(systemName: "gearshape")
//                        }
//                    )
//            }
//            .tabItem {
//                Image(systemName: "house")
//                Text("Home")
//            }
//
//            // Tab 2
//            NavigationView {
//                SecondTabView()
//                    .navigationTitle("Posts")
//                    .navigationBarItems(trailing:
//                        NavigationLink(destination: SettingsView(authViewModel: authViewModel)) {
//                            Image(systemName: "gearshape")
//                        }
//                    )
//            }
//            .tabItem {
//                Label("Posts", systemImage: "list.bullet")
//            }
//        }
//    }
//}
//
