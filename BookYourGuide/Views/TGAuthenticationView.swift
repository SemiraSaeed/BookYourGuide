//
//  TGAuthenticationView.swift
//  BookYourGuide
//
//  Created by Samira Omer on 10/06/2023.
//

import SwiftUI

struct TGAuthenticationView: View {
    var body: some View {
        VStack{
            SignInView()
            NavigationLink("Sign Up", destination: SignUpView())
        }
    }
}
struct SignInView: View{
    @EnvironmentObject var tourGuide: TourGuideViewModel
    @State private var fistName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var password = ""
    var body : some View{
        VStack(spacing: 20) {
            Group{
                Text("First Name")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                TextFieldComponent(label: "First Name", text: $email).disableAutocorrection(true)
                
                Text("Last Name")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                TextFieldComponent(label: "Last Name", text: $password).disableAutocorrection(true)
                Button(action:{
                    tourGuide.signIn(email: email, password: password)
                }){
                    Text("Sign In")
                }
            }}
    }

}
struct SignUpView: View{
    @EnvironmentObject var tourGuide: TourGuideViewModel
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var gender = ""
    
    var body : some View{
        VStack(spacing: 20) {
            Group{
                Text("First Name")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                TextFieldComponent(label: "First Name", text: $firstName).disableAutocorrection(true)
                
                Text("Last Name")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                TextFieldComponent(label: "Last Name", text: $lastName).disableAutocorrection(true)
                Text("Email")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                TextFieldComponent(label: "Email", text: $email).disableAutocorrection(true)
                SecureField("Password", text: $password).autocapitalization(.none)
                
//                Text("Gender")
//                    .font(.headline)
//                    .fontWeight(.semibold)
//                    .frame(maxWidth: .infinity, alignment: .leading)
//                RadioButtonGroup(items: ["Male", "Female"], selectedId: $gender)
                Button(action:{
                    tourGuide.signUp(email: email, firstName: firstName, lastName: lastName, password: password)
                }){
                    Text("Sign Up")
                }
//                NavigationLink("Profile", destination: TGProfile())
            }}
    }
    
}
struct ContentView: View{
    @EnvironmentObject var tourGuide: TourGuideViewModel
    var body: some View{
        NavigationView{
            if tourGuide.userIsAuthenticatedAndSynced{
                TGProfile()
            }
            else{
//                AuthenticationWithAppleView2()
                TGAuthenticationView()

                
            }
        }
    }
}
struct TGAuthenticationView_Previews: PreviewProvider {
    static var previews: some View {
        TGAuthenticationView()
    }
}
