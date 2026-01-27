//
//  ContentView.swift
//  iOS_Task
//
//  Created by Aya Emam on 27/01/2026.
//

import SwiftUI

struct ContentView: View {
    @StateObject var authViewModel = AuthViewModel()
    @AppStorage("isLoggedIn") var isLoggedIn = false

    var body: some View {
        if isLoggedIn {
            HomeView(authViewModel: authViewModel)
        }else {
            LogIn(authViewModel: authViewModel)
        }
    }
}

#Preview {
    ContentView()
}
