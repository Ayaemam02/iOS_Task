//
//  CustomTextField.swift
//  iOS_Task
//
//  Created by Aya Emam on 27/01/2026.
//

import SwiftUI

struct CustomTextField: View {
    var icon: String
    var placeholder: String
    @Binding var text: String
    var isSecure: Bool
    var keyboardType: UIKeyboardType = .default
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.black)
            if isSecure {
                SecureField(placeholder, text: $text)
                    .foregroundColor(.white)
            } else {
                TextField(placeholder, text: $text)
                    .foregroundColor(.white)
                    .keyboardType(keyboardType)
            }
        }
        .padding()
        .background(Color(.darkGray).opacity(0.4))
        .cornerRadius(12)
    }
}
