//
//  ProfileView.swift
//  BookYourGuide
//
//  Created by Samira Omer on 14/05/2023.
//
//
import SwiftUI
import FirebaseAuth
import FirebaseFirestore
import Firebase
import FirebaseFirestoreSwift
import FirebaseCore
final class ProfileViewModel: ObservableObject {

//    @Published
    private(set) var user: user
    init(user: user){
        self.user = user
    }
//    func loadCurrentUser () throws {
//        self.user = try AuthenticationManager.shared.getAuthenticatedUser()
//    }
}

//}
//struct TourDetailView: View {
//  let tour: Tour
//
//  var body: some View {
//    VStack(alignment: .leading) {
//      Text(tour.name)
//        .font(.title)
//        .padding()
//
//      Text(tour.type)
//        .font(.subheadline)
//        .padding()
//
//      Text(tour.description)
//        .padding()
//    }
//    .navigationBarTitleDisplayMode(.inline)
//  }
//}

struct ProfileView: View {
    //    @StateObject private var viewModel2 = SettingsViewModel()
//    private var db = Firestore.firestore()
//    @State private var users: [user] = []
//    @StateObject private var viewModel3 = ProfileViewModel(user: AuthDataResultModel)
    @StateObject var profileVM: ProfileViewModel
//    @ObservedObject var viewModel = ProfileViewModel(user: AuthDataResultModel)
//        @Binding var showSignInView: Bool
    @State private var selectedType: String = "All"
    let user: user
    
    var body: some View {
//        VStack{
        ScrollView{
            VStack(alignment: .leading){
                HStack (spacing: 35){
                    if let profileImageURL = user.profileImageURL {
                        // Load the profile image from the URL
                        // ...
                    } else {
                        // Show a placeholder image
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 100)
                            .foregroundColor(.gray)
                    }
                    
                    
                    Text(profileVM.user.firstName).font(.title2).fontWeight(.semibold)
                    //                    Text(user.lastName).font(.title2).fontWeight(.semibold)
                    ProfileInformation( user: user)
                }
                
                
                
                
                HStack{
                    
                    Spacer()
                    Image(systemName: "plus")
                    NavigationLink(destination: AddTourView() ){
                        Text(" Add tour")
                    }
                }
                .font(.title3).fontWeight(.bold).foregroundColor(Color("Brown1"))
                Divider()
                VStack(alignment: .leading, spacing: 414){
                    Text("Group Tour").fontWeight(.bold)
                                    ToursList(selectedType: selectedType, toursList: [])
                    Text("Private Tour").fontWeight(.bold)
                                    ToursList(selectedType: selectedType, toursList: [])
                }
                
                
//                .onAppear {
//                    do {
//                        try viewModel.loadCurrentUser()
//                    } catch {
//                        print(error.localizedDescription)
//                    }
//                }
                
            }.padding(.leading)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            Text("Notification")
                        } label: {
                            Image(systemName: "bell")
                                .foregroundColor(.black)
                                .font(.title2)
                        }
                    }}
//                .onAppear{
//                        do {
//                            try profileVM.loadCurrentUser()
//                            print("Current user UID: \(Auth.auth().currentUser?.uid ?? "None")")
//                            //                fetchData()
//                        } catch {
//                            print(error.localizedDescription)
//                        }
//                    }
        }
        
    }
   
    
}


struct ProfileInformation: View{


    let user: user

    var body: some View {
        VStack(alignment: .leading){
            HStack{
                Text(user.firstName).font(.title2).fontWeight(.semibold)
                Text(user.lastName).font(.title2).fontWeight(.semibold)

                }
            Text("Riyadh")
            Text(user.gender)


        }
    }
}

//
//
//struct ProfileView_Previews: PreviewProvider {
//
//
//    static var previews: some View {
//        let user = user(firstName: "John", lastName: "Doe", dateOfBirth: Date(), email: "john.doe@example.com", mobileNumber: "1234567890", gender: "Male", profileImageURL: "nil", iDImageSelected: "", licenseImageSelected: "", uid: "123")
//        ProfileView(user: user)
//    }
//}

//import SwiftUI
//import FirebaseAuth
//import FirebaseFirestore
//
//import Firebase
//import FirebaseFirestoreSwift
//
//import FirebaseCore
//
//final class ProfileViewModel: ObservableObject {
//    @Published private(set) var user: AuthDataResultModel? = nil
//
//
//    func loadCurrentUser() throws {
//        print("Loading current user...")
//        self.user = try AuthenticationManager.shared.getAuthenticatedUser()
//    }
//}
//
//struct ProfileView1: View {
//    @ObservedObject var viewModel = ProfileViewModel()
//    @State private var users: [user] = []
//
//    private var db = Firestore.firestore()
//    init() {
//            print("ProfileViewModel initialized")
//        }
//    var body: some View {
//        VStack{
//            Text("Profile view")
//            VStack(alignment: .leading, spacing: 20) {
//                Text(Auth.auth().currentUser?.displayName?.components(separatedBy: " ").first ?? "").font(.title2).fontWeight(.semibold)
//                Text(Auth.auth().currentUser?.displayName?.components(separatedBy: " ").last ?? "").font(.title2).fontWeight(.semibold)
//                Text(Auth.auth().currentUser?.email ?? "").font(.title2).fontWeight(.semibold)
//
//
//                if let currentUser = Auth.auth().currentUser {
//                    if let displayName = currentUser.displayName {
//                        let components = displayName.components(separatedBy: " ")
//                        let firstName = components.first ?? ""
//                        let lastName = components.last ?? ""
//                        Text("Signed-in user's first name: \(firstName)")
//                        Text("Signed-in user's last name: \(lastName)")
//                    } else {
//                        Text("Signed-in user has no display name")
//                    }
//                } else {
//                    Text("No signed-in user")
//                }
//                VStack(alignment: .leading, spacing: 20) {
//                    Text(users.first?.firstName ?? "").font(.title2).fontWeight(.semibold)
//                    Text(users.first?.lastName ?? "").font(.title2).fontWeight(.semibold)
//                    Text(users.first?.gender ?? "").font(.title2).fontWeight(.semibold)
//                }
//            }
//            .padding(.horizontal).padding(.top)
//            .onAppear {
//                do {
//                    try viewModel.loadCurrentUser()
//                    print("Current user UID: \(Auth.auth().currentUser?.uid ?? "None")")
//                    //                fetchData()
//                } catch {
//                    print(error.localizedDescription)
//                }
//            }
//        }
//
//    }
//
////
//    func fetchData() {
//        print("Fetching data...")
//        guard let currentUserUID = Auth.auth().currentUser?.uid else {
//            print("No authenticated user")
//            return
//        }
//        print("Fetching data for user with UID: \(currentUserUID)")
//        db.collection("users").whereField("uid", isEqualTo: currentUserUID).addSnapshotListener { (querySnapshot, error) in
//            if let error = error {
//                print("Error fetching data: \(error.localizedDescription)")
//                return
//            }
//            guard let documents = querySnapshot?.documents else {
//                print("No documents")
//                return
//            }
//            print("Fetched \(documents.count) documents")
//            for document in documents {
//                print("Document data: \(document.data())")
//            }
//            self.users = documents.compactMap { queryDocumentSnapshot -> user? in
//                return try? queryDocumentSnapshot.data(as: user.self)
//            }
//            print("Parsed \(self.users.count) users")
//        }
//    }
//
//}
//struct ProfileView1_Previews: PreviewProvider {
//    
//    
//    static var previews: some View {
//        let user = user(firstName: "John", lastName: "PV1", dateOfBirth: Date(), email: "john.doe@example.com", mobileNumber: "1234567890", gender: "Male", profileImageURL: "nil", iDImageSelected: "", licenseImageSelected: "", uid: "123")
//        ProfileView1()
//    }
//}
