//
//  LogIn.swift
//  iOS_Task
//
//  Created by Aya Emam on 27/01/2026.
//

import SwiftUI

struct LogIn: View {
    @ObservedObject var authViewModel: AuthViewModel
    @State private var phone: String = ""
    @State private var password: String = ""
    @State private var isPasswordVisible: Bool = false
    @State private var navigateToSign = false
    @State private var navigateTOHome = false

    var body: some View {
        NavigationStack
        {
            ZStack{
                Color.white
                    .ignoresSafeArea()
                VStack (spacing: 20){
                    Text(NSLocalizedString("welcome", comment: "Welcome Back"))
                            .font(.title2)
                            .bold().foregroundColor(.black)
                        
                        Spacer().frame(height: 40)

                        CustomTextField(icon: "phone", placeholder: NSLocalizedString("phone", comment: "phone"), text: $phone, isSecure: false)
                        
                        CustomTextField(icon: isPasswordVisible ? "eye" : "eye.slash", placeholder: NSLocalizedString("password", comment: "password"), text: $password, isSecure: !isPasswordVisible)
                            .onTapGesture {
                                isPasswordVisible.toggle()
                            }
                        Spacer().frame(height: 20)
                        Button(action: {
                            authViewModel.logIn(phone: phone, password: password)
                        }) {
                            Text(NSLocalizedString("login", comment: "login"))
                                .frame(maxWidth: .infinity)
                                .padding()
                                .foregroundColor(.white)
                                .bold(true)
                                .background(.orange)
                                .cornerRadius(12)
                        }
                        HStack {
                            Text(NSLocalizedString("don'tHaveAccount", comment: "to register"))
                                .foregroundColor(.gray)
                            Button(action: {
                                navigateToSign = true
                            }) {
                                Text(NSLocalizedString("register", comment: "register"))
                                    .foregroundColor(.orange)
                                    .bold()
                            }
                        }
                    }
                        .navigationDestination(isPresented: $navigateToSign) {
                            Register(authViewModel: authViewModel)
                        }
                        .toolbar {
                                        ToolbarItem(placement: .topBarTrailing) {
                                            Button(NSLocalizedString("changeLanguage", comment: "")) {
                                                authViewModel.toggleLanguage()
                                            }.foregroundColor(.orange)
                                        }
                                    }
                        .alert(authViewModel.alertMessage, isPresented: $authViewModel.showAlert) {
                            Button("OK", role: .cancel) { }
                        }
            }
        }
    }
}
