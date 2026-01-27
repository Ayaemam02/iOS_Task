//
//  AuthViewModel.swift
//  iOS_Task
//
//  Created by Aya Emam on 27/01/2026.
//

import Foundation
import SwiftUI

class AuthViewModel : ObservableObject {
    
    @Published var alertMessage: String = ""
    @Published var showAlert: Bool = false
    @Published var errorMessage: String = ""
    
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    
    func signUp(fullName: String, email: String, phone: String, password: String){
              
        guard validation(fullName: fullName, email: email, phone: phone, password: password) else {
            showAlert = true
            alertMessage = errorMessage
            return
        }
           
      let user = User(
        fullName: fullName,
        email: email,
        phone: phone,
        password: password
      )
        saveUser(user)
        isLoggedIn = true
        
    }
    private func validation (fullName: String, email: String, phone: String, password: String) -> Bool {
        
        if fullName.isEmpty {
            errorMessage = "full name is required"
            return false
        }
        
        if email.isEmpty {
            errorMessage = "email is required"
            return false
        }
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        if !NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email) {
            errorMessage = "invalid email format"
            return false
        }

        if phone.isEmpty {
            errorMessage = "phone is required"
            return false
        }
        if phone.count != 11 {
            errorMessage = "phone number must be 11 digits"
            return false
        }
        if !CharacterSet.decimalDigits.isSuperset(of: CharacterSet(charactersIn: phone)) {
            errorMessage = "phone must contain digits only"
            return false
        }

        if password.isEmpty {
            errorMessage = "password is required"
            return false
        }
        if password.count < 6 {
            errorMessage = "password must be 6 digits"
            return false
        }
        
        return true
    }
    
    private func saveUser (_ user : User){
        if let data = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(data, forKey: "user")
        }
    }
    
    func logIn (phone : String , password : String) {
        if phone.isEmpty || password.isEmpty {
            showAlert = true
            alertMessage = "all fields are required"
            return
        }
        guard let savedUser = loadUserData() else {
            showAlert = true
            alertMessage = "user not found"
            return
        }
        
        if savedUser.phone != phone || savedUser.password != password {
            showAlert = true
            alertMessage = "incorrect phone or password"
            return
        }
        isLoggedIn = true 
    }
    
    private func loadUserData () -> User? {
        guard let data  = UserDefaults.standard.data(forKey: "user")  else {
            return nil
        }
        return try? JSONDecoder().decode(User.self, from: data)
    }
    
    func logOut(){
        isLoggedIn = false
    }
    
    
    func toggleLanguage() {
        let currentLanguage = UserDefaults.standard.stringArray(forKey: "AppleLanguages")?.first ?? "en"
        let newLanguage = currentLanguage == "ar" ? "en" : "ar"
        UserDefaults.standard.set([newLanguage], forKey: "AppleLanguages")
        showAlert = true
        alertMessage = "channge language"
        exit(0)
        }
    
    private func setAlert(_ message: String) {
        self.alertMessage = message
        self.showAlert = true
    }
}
