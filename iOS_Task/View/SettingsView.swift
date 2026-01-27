//
//  SettingsView.swift
//  iOS_Task
//
//  Created by Aya Emam on 29/01/2026.
//

import SwiftUI

struct SettingsView: View {

    @ObservedObject var authViewModel: AuthViewModel

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {

                // MARK: - Language Section
                VStack(alignment: .leading, spacing: 12) {
                    Text(NSLocalizedString("language", comment: "language"))
                        .font(.headline)

                    Button {
                        authViewModel.toggleLanguage()
                    } label: {
                        HStack {
                            Text(NSLocalizedString("change_language", comment: "change language"))
                            Spacer()
                            Image(systemName: "globe")
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                    }
                }

                // MARK: - Logout Section
                VStack(alignment: .leading, spacing: 12) {
                    Text(NSLocalizedString("account", comment: "account"))
                        .font(.headline)

                    Button {
                        authViewModel.logOut()
                    } label: {
                        HStack {
                            Text(NSLocalizedString("logout", comment: "logout"))
                            Spacer()
                            Image(systemName: "arrow.backward.square")
                        }
                        .foregroundColor(.red)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                    }
                }

                Spacer()
            }
            .padding()
            .navigationTitle(NSLocalizedString("settings", comment: "settings"))
        }
    }
}
