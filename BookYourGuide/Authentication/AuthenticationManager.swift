//
//  SwiftUIView.swift
//  BookYourGuide
//
//  Created by Samira Omer on 09/05/2023.
//


import SwiftUI
import Foundation
import Firebase
import FirebaseAuth


struct AuthDataResultModel{
    let uid: String
    let email: String?
    let photoUrl: String?
//    let firstName: String
    init(user: User){
        self.uid = user.uid
        self.email = user.email
        self.photoUrl = user.photoURL?.absoluteString
//        self.firstName = user.firstName
    }
}

enum AuthProviderOption: String{
    case email = "password"
    case google = "google.com"
    case apple = "apple.com"
}

final class AuthenticationManager{
    static let shared = AuthenticationManager()
    private init() {  }
    
    func getAuthenticatedUser() throws -> AuthDataResultModel{
        guard let user = Auth.auth().currentUser else {
            throw URLError(.badServerResponse)
        }
        
        return AuthDataResultModel(user: user)
    }
    
    func getProviders() throws -> [AuthProviderOption] {
        guard let providerData = Auth.auth().currentUser?.providerData else {
            throw URLError(.badServerResponse)
        }
        var providers: [AuthProviderOption] = []
        for provider in providerData {
            if let option = AuthProviderOption(rawValue: provider.providerID){
                providers.append(option)
            }else{
                assertionFailure(" Provider option not found: \(provider.providerID)")
            }
        }
        print(providers)
        return providers
    }
    func signOut() throws {
        try Auth.auth().signOut()
    }
    func delete() async throws {
        guard let user = Auth.auth().currentUser else {
            throw URLError(.badURL)
        }
        try await user.delete()
        
    }
}
    
    
//extension AuthenticationManager {
//
//    @discardableResult
//    func createUser(email: String, password: String) async throws -> AuthDataResultModel {
//        let authDataResult = try await Auth.auth().createUser(withEmail: email, password: password)
//        let user = BookYourGuide.User(uid: authDataResult.user.uid, email: authDataResult.user.email)
//        return AuthDataResultModel(user: user)
//    }
//
//    @discardableResult
//    func signInWithApple(tokens: SignInWithAppleResult) async throws -> AuthDataResultModel {
//        let credential = OAuthProvider.credential(withProviderID: AuthProviderOption.apple.rawValue, idToken: tokens.token, rawNonce: tokens.nonce)
//        let authDataResult = try await Auth.auth().signIn(with: credential)
//        let user = BookYourGuide.User(uid: authDataResult.user.uid, email: authDataResult.user.email)
//        return AuthDataResultModel(user: user)
//    }
//
//    func signIn(credential: AuthCredential) async throws -> AuthDataResultModel {
//        let authDataResult = try await Auth.auth().signIn(with: credential)
//        let user = BookYourGuide.User(uid: authDataResult.user.uid, email: authDataResult.user.email)
//        return AuthDataResultModel(user: user)
//    }
//
//}

extension AuthenticationManager {


    @discardableResult
    func createUser(email: String, password: String) async throws -> AuthDataResultModel {
        let authDataResult = try await Auth.auth().createUser(withEmail: email, password: password)
        return AuthDataResultModel(user: authDataResult.user)
    }
    @discardableResult
    func signInWithApple(tokens: SignInWithAppleResult) async throws -> AuthDataResultModel {
        let credential = OAuthProvider.credential(withProviderID: AuthProviderOption.apple.rawValue, idToken: tokens.token, rawNonce: tokens.nonce)
        return try await signIn(credential: credential)
    }
    func signIn(credential: AuthCredential) async throws -> AuthDataResultModel {
        let authDataResult = try await Auth.auth().signIn(with: credential)
        return AuthDataResultModel(user: authDataResult.user)
    }

}
//struct AuthenticationManager_Previews: PreviewProvider {
//    static var previews: some View {
//        AuthenticationManager()
//    }
//}
