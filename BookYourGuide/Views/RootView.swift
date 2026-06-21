//
//  RootView.swift
//  BookYourGuide
//
//  Created by Samira Omer on 14/05/2023.
//

import SwiftUI


struct RootView: View {
    @State private var showSignInView: Bool = false
    var profileVM: ProfileViewModel

    let user: user
    var body: some View {
        ZStack {
            //            if !showSignInView {
            NavigationStack {
                //                    SettingsView(showSignInView: $showSignInView)
                RegistrationFormView()
            }
            
        }
        
        .onAppear{
            let authUser = try? AuthenticationManager.shared.getAuthenticatedUser()
            self.showSignInView = authUser == nil
        }.fullScreenCover(isPresented: $showSignInView){
            NavigationStack{
                AuthenticationWithAppleView2()
            }
        }
        
    }
}


//struct RootView_Previews: PreviewProvider {
//    let user: Userobj
//    static var previews: some View {
//        RootView(user: user)
//    }
//}
