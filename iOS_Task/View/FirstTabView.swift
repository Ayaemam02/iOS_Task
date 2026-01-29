//
//  FirstTabView.swift
//  iOS_Task
//
//  Created by Aya Emam on 28/01/2026.
//

import SwiftUI

struct FirstTabView: View {
    @StateObject var authViewModel: AuthViewModel
    var body: some View {
        NavigationStack{
            ScrollView(){
                VStack{
                    Text(NSLocalizedString("categories", comment: "categories"))
                        .font(.headline)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(categories) { category in
                                VStack(spacing: 8) {
                                    Image(systemName: category.icon)
                                        .font(.system(size: 24))
                                        .foregroundColor(.white)
                                    
                                    Text(category.title)
                                        .font(.caption)
                                        .foregroundColor(.white)
                                }
                                .frame(width: 100, height: 100)
                                .background(Color.orange)
                                .cornerRadius(16)
                            }
                        }
                    }
                    
                    Text(NSLocalizedString("recommended", comment: "recommended"))
                        .font(.headline)
                    
                    VStack(spacing: 16) {
                        ForEach(items) { item in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(item.title)
                                    .font(.headline)
                                
                                Text(item.subtitle)
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle(NSLocalizedString("home", comment: "Home title"))
            .navigationBarBackButtonHidden(true)
            .navigationBarItems(trailing:
                                    NavigationLink(destination: SettingsView(authViewModel: authViewModel)) {
                Image(systemName: "gearshape").foregroundColor(.orange)
            })
        }
    }
}


