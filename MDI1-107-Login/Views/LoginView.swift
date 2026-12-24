//
//  ContentView.swift
//  MDI1-107-Login
//
//  Created by Jose Eduardo Becerra Flores on 22/12/26.
//

import SwiftUI

struct LoginView: View {
    
    @State var emailValue: String = ""
    @State var passwordValue: String = ""
    @State var message: String = ""
    @State var isLoggedIn: Bool = false
    
    var isFormValid: Bool {
        emailValue.count >= 3 && passwordValue.count >= 4
    }
    
    func handleLogin(){
        if emailValue == "admin" && passwordValue == "secret123" {
            message = "Hello \(emailValue)"
            isLoggedIn = true
        } else {
            message = "Wrong or empty password/email"
            isLoggedIn = false
        }
    }
    
    var body: some View {
        NavigationStack{
            VStack(spacing: 20){
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 72))
                    .foregroundStyle(.blue)
                    .accessibilityIdentifier("loginIcon")
                
                Text("UI Testing Demo")
                    .font(.largeTitle.bold())
                
                Text(message)
                    .font(.headline)
                    .foregroundStyle(isLoggedIn ? .green : .red)
                    .padding()
                    .transition(.opacity)
                    .accessibilityIdentifier("messageText")
                
                VStack(spacing: 16){
                    TextField("Enter your email...", text: $emailValue)
                        .textFieldStyle(.roundedBorder)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                        .accessibilityIdentifier("emailTextField")
                    
                    SecureField("Enter your password...", text: $passwordValue)
                        .textFieldStyle(.roundedBorder)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                        .accessibilityIdentifier("passwordTextField")
                }
                .padding(.horizontal)
                
                Button("Login"){
                    handleLogin()
                }
                .buttonStyle(.glassProminent)
                .disabled(!isFormValid)
                .accessibilityIdentifier("loginButton")
                
                if isLoggedIn {
                    NavigationLink("Go to home view", destination: HomeView())
                        .accessibilityIdentifier("goToHomeViewButton")
                        .buttonStyle(.borderedProminent)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .animation(.easeInOut, value: message)
            .animation(.easeInOut, value: isLoggedIn)
        }
    }
}

#Preview {
    LoginView()
}
