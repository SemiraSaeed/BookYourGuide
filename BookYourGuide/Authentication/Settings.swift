//  Settings.swift
//  BookYourGuide
//
//  Created by Samira Omer on 14/05/2023.
//
import Foundation
import SwiftUI
@MainActor
final class SettingsViewModel: ObservableObject {
    @Published var authProviders: [AuthProviderOption] = []
    @Published var authUser: AuthDataResultModel? = nil
    
//    func loadAuthProviders() {
//        if let providers = try? AuthenticationManager.shared.getProviders () {
//            authProviders = providers
//        }
//
//    }
//
//    func loadAuthUser() {
//        self.authUser = try? AuthenticationManager.shared.getAuthenticatedUser ()}
//
    func signOut ()throws {
        try AuthenticationManager.shared.signOut()
        
    }
    
    func deleteAccount() async throws {
        try await AuthenticationManager.shared.delete()
        
    }
    //    func resetPassword() async throws {
    //        let authUser = try AuthenticationManager.shared.getAuthenticatedUser()
    //
    //        guard let email = authUser.email else {
    //            throw URLError(.fileDoesNotExist)
    //        }
    //        try await AuthenticationManager.shared.resetPassword(email: email)
    //    }
    //    func updateEmail() async throws{
    //        let email = "hiii123@gmail.com"
    //        try await AuthenticationManager.shared.updateEmail(email: email)
    //    }
    //    func updatePassword() async throws{
    //        let password = "hiii123"
    //        try await AuthenticationManager.shared.updatePassword(password: password)
    //    }
    
    
    //    func linkAppleAccount () async throws {
    //        let helper = SignInAppleHelper ()
    //        let tokens = try await helper.startSignInWithAppleFlow()
    //        self.authUser = try await AuthenticationManager.shared.linkApple (tokens: tokens)
    //    }
    
}



//struct Settings_Previews: PreviewProvider {
//
//    static var previews: some View {
//        NavigationStack{
//            Settings(showSignInView: .constant(false))
//
//        }
//    }
//}
////
struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    @Binding var showSignInView: Bool
    var body: some View {
        //        List {
        Button("Log out") {
            Task {
                do {
                    
                    try viewModel.signOut()
                    showSignInView = true
                } catch {
                    print (error)
                }
                
            }
            
        }
        //            Button(role: .destructive){
        //                Task {
        //                    do {
        //
        //                        try viewModel.signOut()
        //                        showSignInView = true
        //                    } catch {
        //                        print (error)
        //                    }}
        //
        //            } label: {
        //                Text("Delete Account")
        //            }
        
        .navigationBarTitle("Settings")
        
//    }
    }

}
struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack{
            SettingsView(
                showSignInView:.constant(false)
            )

        }
    }
}

