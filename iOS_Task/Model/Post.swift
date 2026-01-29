//
//  Post.swift
//  iOS_Task
//
//  Created by Aya Emam on 28/01/2026.
//

import Foundation

struct Post : Codable , Identifiable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}
