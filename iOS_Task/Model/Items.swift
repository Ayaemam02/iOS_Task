//
//  Items.swift
//  iOS_Task
//
//  Created by Aya Emam on 29/01/2026.
//

import Foundation

struct Items: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
}
// fake items data

let items = [
    Items(title: "SwiftUI Basics", subtitle: "Learn the fundamentals"),
    Items(title: "MVVM Pattern", subtitle: "Clean architecture"),
    Items(title: "Networking", subtitle: "Fetch data from API"),
    Items(title: "Offline Mode", subtitle: "Handle no internet"),
    Items(title: "Localization", subtitle: "Arabic & English support")
]
