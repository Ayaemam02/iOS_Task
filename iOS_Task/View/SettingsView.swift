//
//  SettingsView.swift
//  iOS_Task
//
//  Created by Aya Emam on 29/01/2026.
//

import SwiftUI

struct SettingsView: View {

    @ObservedObject var authViewModel: AuthViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
            VStack() {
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
                        .foregroundColor(.black)
                    }
                }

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
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button(action: {
                            dismiss()
                        }) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(.orange)
                                .font(.system(size: 18, weight: .bold))
                        }

                }
            }
    }
}
