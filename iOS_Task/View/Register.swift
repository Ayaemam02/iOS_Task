//
//  Register.swift
//  iOS_Task
//
//  Created by Aya Emam on 27/01/2026.
//

import SwiftUI

struct Register: View {
    @ObservedObject var authViewModel: AuthViewModel
    @State private var fullName: String = ""
    @State private var phone: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var isPasswordVisible: Bool = false
    @State private var showSuccessAlert = false
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack{
            Color.white
                .ignoresSafeArea()
            VStack(spacing: 20){
                
                Text(NSLocalizedString("started", comment: "started"))
                    .font(.title2)
                    .bold().foregroundColor(.black)
                
                Text(NSLocalizedString("details", comment: "details"))
                    .font(.subheadline)
                    .foregroundColor(.gray)
                Spacer().frame(height: 40)

                CustomTextField(icon: "person", placeholder: NSLocalizedString("fullName", comment: "fullName"), text: $fullName, isSecure: false)
                
                CustomTextField(icon: "envelope", placeholder: NSLocalizedString("email", comment: "email"), text: $email, isSecure: false)
                
                CustomTextField(icon: "phone", placeholder: NSLocalizedString("phone", comment: "phone"), text: $phone, isSecure: false , keyboardType: .namePhonePad)
                
                CustomTextField(icon: isPasswordVisible ? "eye" : "eye.slash", placeholder: NSLocalizedString("password", comment: "password"), text: $password, isSecure: !isPasswordVisible)
                    .onTapGesture {
                        isPasswordVisible.toggle()
                    }
                
                Button(action: {
                    authViewModel.signUp(
                        fullName: fullName,
                        email: email,
                        phone: phone,
                        password: password
                    )
                }) {
                    Text(NSLocalizedString("register", comment: "register"))
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundColor(.white)
                        .background(.orange)
                        .cornerRadius(12)
                }
            }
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
                .alert(authViewModel.alertMessage, isPresented: $authViewModel.showAlert) {
                    Button("OK", role: .cancel) { }
                }

        }
        
    }
}

//#Preview {
//    Register()
//}
