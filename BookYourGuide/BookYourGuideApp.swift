//
//  BookYourGuideApp.swift
//  BookYourGuide
//
//  Created by Samira Omer on 09/05/2023.
//

import SwiftUI
import Firebase
import FirebaseCore
import FirebaseFirestore
import UIKit
@main
struct BookYourGuideApp: App {
    
  
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
//    let userInstance = user(firstName: "John", lastName: "Doe", dateOfBirth: Date(), email: "john.doe@example.com", mobileNumber: "123456789", gender: "Male", profileImageURL: nil, iDImageSelected: "", licenseImageSelected: "", uid: "nil")
//    var profileVM: ProfileViewModel
//    static let profileVM = ProfileViewModel(user: user.data)
//    static let tourGuideVM = TourGuideViewModel(tourGuide:  TourGuide.data)
   
    var body: some Scene {
        
         WindowGroup {
             let tourGuide = TourGuideViewModel()
//                Mainpage1( user: userInstance, profileVM: BookYourGuideApp.profileVM)
//                RegistrationFormView()
//                ProfileView(user: userInstance)
//             Mainpage1()
                 ContentView().environmentObject(tourGuide)
        }
    }
}
class AppDelegate: NSObject, UIApplicationDelegate {
    var window: UIWindow?
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        FirebaseApp.configure()

        print("Configured Firebase")
        return true
    }
}

//                MainPage2(user: user)
//                let user = user(firstName: "John", lastName: "Doe", dateOfBirth: Date(), email: "john.doe@example.com", mobileNumber: "1234567890", gender: "Male", profileImageURL: "nil", iDImageSelected: "", licenseImageSelected: "", uid: "123")
//                MainPageforTourGuide(user: user)
