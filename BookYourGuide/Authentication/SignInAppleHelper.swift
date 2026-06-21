////
////  SignInAppleHelper.swift
////  BookYourGuide
////
////  Created by Samira Omer on 14/05/2023.
////
//
//import SwiftUI
//
//
//@MainActor
//final class SignInÄppleHelper:NSObject {
//
//    private var currentNonce: String?
//    private var completionHandler: ((Result<SignInWithAppleResult, Error>) -> Void)? = nil
//    func startSignInWithAppleFlow(completion: @escaping (Result<SignInWithAppleResult, Error>) -> Void) {
//        guard let topVC = Utilities.shared.topViewController() else{
//            completion(.failure(URLError(.badURL)))
//            return
//
//        }
//
//        let nonce = randomNonceString()
//        currentNonce = nonce
//        completionHandler = completion
//
//        let appleIDProvider = ASAuthorizationAppleIDProvider()
//        let request = appleIDProvider.createRequest()
//        request.requestedScopes = [.fullName, .email]
//        request.nonce = sha256(nonce)
//
//        let authorizationController = ASAuthorizationController (authorizationRequests: [request])
//        authorizationController.delegate = self
//        authorizationController.presentationContextProvider = topVC
//        authorizationController.performRequests()
//
//    }
//
////Adapted from https://autho.com/docs/api-auth/tutorials/noncergenerate-a-cryptographically-randon-nonce
//    private func randomNonceString(length: Int = 32) -> String{
//
//    }
