//
//  TourGuideVIewModel.swift
//  BookYourGuide
//
//  Created by Samira Omer on 10/06/2023.
//

import SwiftUI
//import Foundation
import FirebaseAuth
import FirebaseFirestore
import FirebaseFirestoreSwift
import FirebaseFirestoreSwift


class TourGuideViewModel: ObservableObject{
    
    @Published  var tourGuide: TourGuide?
    
//    init(tourGuide: TourGuide) {
//        self.tourGuide = tourGuide
//    }
    private let auth = Auth.auth()
    private let db = Firestore.firestore()
    var uuid: String?{
        auth.currentUser?.uid
    }
    var userIsAuthenticated: Bool {
        auth.currentUser != nil
        
    }
    var userIsAuthenticatedAndSynced: Bool {
        tourGuide != nil && userIsAuthenticated
        
    }
    
    // Firebase Auth Functions
    func signIn(email: String, password: String) {
        auth.signIn(withEmail: email, password: password) { [weak self] result, error in
            guard result != nil, error == nil else { return }
            DispatchQueue.main.async {
                self?.sync()
                
            }
            
        }
    }
    func signUp(email: String, firstName: String, lastName: String, password: String){
        auth.createUser(withEmail: email, password: password){ [weak self] result, error in
            guard result != nil, error == nil else { return }
            DispatchQueue.main.async {
                self?.add(TourGuide(firstName: firstName, lastName: lastName))
                self?.sync()
            }}
        
    }
    func signOut(){
        do {
            try auth.signOut()
            self.tourGuide = nil
        } catch {
            print("Error signing out user: \(error)")
            
        }
        
    }
    // Firestore Functions for User Data
    private func sync() {
        guard userIsAuthenticated else { return }
        db.collection("TourGuide").document (self.uuid!).getDocument { (document, error) in
            guard document != nil, error == nil else { return }
            do {
                try self.tourGuide = document!.data(as: TourGuide.self)
            } catch{
                print("Sync error: \(error)")
            }
            
        }
        
    }
    private func add(_ tourGuide: TourGuide){
        guard userIsAuthenticated else {return}
        do{
            let _ = try db.collection("TourGuide").document(self.uuid!).setData(from: tourGuide)
        } catch{
            print("Error adding: \(error)")
        }
    }
//    func addUserToFirestore(tourGuide: TourGuide) {
////        let db = Firestore.firestore()
//
//        let data = [
////            "firstName": TourGuide.firstName,
////            "lastName": TourGuide.lastName,
////            "dateOfBirth": user.dateOfBirth,
////            "email": user.email,
//
//            "gender": tourGuide.gender,
////            "profileImageURL": user.profileImageURL,
////            "iDImageSelected": user.iDImageSelected,
////            "licenseImageSelected": user.licenseImageSelected
//        ] as [String : Any]
//
//        db.collection("TourGuide").addDocument(data: data) { error in
//            if let error = error {
//                print("Error adding document: \(error)")
//            } else {
//                print("Document added")
//            }
//        }
//    }
    private func update(){
        guard userIsAuthenticatedAndSynced else {return}
        do{
            let _ = try db.collection("TourGuide").document(self.uuid!).setData(from: tourGuide)
        } catch{
            print("Error updating: \(error)")
        }
    }
}
