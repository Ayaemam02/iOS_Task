//
//  Category.swift
//  iOS_Task
//
//  Created by Aya Emam on 29/01/2026.
//

import Foundation

struct Category: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
}

// fake categories data

let categories = [
    Category(title: NSLocalizedString("Technology", comment: "Technology"), icon: "desktopcomputer"),
    Category(title: NSLocalizedString("Business", comment: "Business"), icon: "briefcase"),
    Category(title: NSLocalizedString("Health", comment: "Health"), icon: "heart"),
    Category(title: NSLocalizedString("Sports", comment: "Sports"), icon: "sportscourt"),
    Category(title: NSLocalizedString("Science", comment: "Science"), icon: "atom")
]
