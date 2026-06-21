//////
//////  MainPage2.swift
//////  BookYourGuide
//////
//////  Created by Samira Omer on 21/05/2023.
//////
////
//import SwiftUI
//
//struct MainPage2: View {
//    let user: user
//    var body: some View {
//
//
////
//        NavigationView{
//            ZStack{
//
//                Image("bg1").resizable().blur(radius: 1).frame(width: 592, height: 865).overlay(Rectangle().opacity(0.6))
//
//
//                Text("How would you like to join in?").padding(.bottom,63).foregroundColor(.white).padding(.bottom, 183).font(.title2)
//                    HStack{
//                        NavigationLink(destination: AuthenticationWithAppleView2(user: user, showSignInView: .constant(false)))
//                        {
//
//                            Rectangle().foregroundColor(.accentColor).frame(width: 140, height: 115).cornerRadius(10).overlay(Text("As a Tour Guide").foregroundColor(.white)).padding(.trailing)
//
//                        }
//
//
////                        NavigationLink(destination: MainPageForTourist(user: user)){
////                            Rectangle().foregroundColor(.accentColor).frame(width: 140, height: 115).cornerRadius(10).overlay(Text("As a Tourist").foregroundColor(.white))}
//
//                    }
//                }
//        }.edgesIgnoringSafeArea(.top)
//    }
//}
//struct MainPage2_Previews: PreviewProvider {
//    static var previews: some View {
//
//        NavigationView{
//            let user = user(firstName: "John", lastName: "Doe", dateOfBirth: Date(), email: "john.doe@example.com", mobileNumber: "1234567890", gender: "Male", profileImageURL: "nil", iDImageSelected: "", licenseImageSelected: "", uid: "123")
////            let user: Userobj
//            MainPage2(user: user)
//
//        }
//    }
//}
