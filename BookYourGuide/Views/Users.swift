////
////  User.swift
////  BookYourGuide
////
////  Created by Samira Omer on 16/05/2023.
////
//import SwiftUI
//import Firebase
//import FirebaseFirestoreSwift
//import FirebaseFirestore
//import FirebaseCore
//struct user: Identifiable, Codable {
//    let id = UUID()
//    
//    
//    var firstName: String
//    var lastName: String
//    var dateOfBirth: Date
//    var email: String
//    var mobileNumber: String
//    var gender: String
//    var profileImageURL: String?
//// Add a UID property to the User struct
//    var uid: String?
//    
//    var age: Int {
//        let calendar = Calendar.current
//        let ageComponents = calendar.dateComponents([.year], from: dateOfBirth, to: Date())
//        return ageComponents.year ?? 0
//    }
//    enum CodingKeys: String, CodingKey {
//        case firstName
//        case lastName
//        case dateOfBirth
//        case email
//        case mobileNumber
//        case gender
//        case profileImageURL
//        case uid // Add a new case for the UID property
//    }
//}
//
//
//
//func addUserToFirestore(user: user) {
//    @Environment(\.presentationMode) var presentationMode
//    let db = Firestore.firestore()
//    var newUser = user
//    
//    // Generate a new UID for the user
//    let uid = UUID().uuidString
//    newUser.uid = uid
//    
//    // Add the new user document to Firestore
//    let userDocument = db.collection("users").document(uid)
//    do {
//        try userDocument.setData(from: newUser)
//        
//        presentationMode.wrappedValue.dismiss()
//        print("User added to Firestore!")
//    } catch let error {
//        print("Error adding user to Firestore: \(error.localizedDescription)")
//    }
//}
//
//// Define a User struct to represent user data
////struct User: Codable {
////    var firstName: String
////    var lastName: String
////    var dateOfBirth: Date
////    // add other fields as needed
////}
////
////// Create a new user document in Firestore
////func addUserToFirestore(user: User, email: String) {
////    // Get a reference to  Firestore database
////    let db = Firestore.firestore()
////    // Create a reference to  "users" collection
////    let userDocument = db.collection("users").document(email)
////    do {
////        try userDocument.setData(from: user)
////        print("User data added to Firestore!")
////    } catch let error {
////        print("Error adding user data to Firestore: \(error.localizedDescription)")
////    }
////}
//struct RegistrationFormView: View {
//    @Environment(\.presentationMode) var presentationMode
//    @State private var firstName = ""
//    @State private var lastName = ""
//    @State private var dateOfBirth = Date()
//    @State private var email = ""
//    @State private var mobileNumber = ""
//    @State private var gender = ""
//    @State private var profileImage: UIImage?
//
//    @State private var showImagePicker = false
//    @State private var sourceType: UIImagePickerController.SourceType = .photoLibrary
//    @State private var showErrorAlert = false
//    @State private var errorTitle = ""
//    @State private var errorMessage = ""
//    var body: some View {
//        Form {
//            Section(header: Text("Personal Information")) {
//                TextField("First Name", text: $firstName)
//                TextField("Last Name", text: $lastName)
//                DatePicker("Date of Birth", selection: $dateOfBirth, displayedComponents: .date)
//                Picker("Gender", selection: $gender) {
//                    Text("Male").tag("Male")
//                    Text("Female").tag("Female")
//                   
//                }
//            }
//
//            Section(header: Text("Contact Information")) {
//                TextField("Email", text: $email)
//                    .keyboardType(.emailAddress)
//                TextField("Mobile Number", text: $mobileNumber)
//                    .keyboardType(.phonePad)
//            }
//
//            Section(header: Text("Profile Picture")) {
//                if let image = profileImage {
//                    Image(uiImage: image)
//                        .resizable()
//                        .aspectRatio(contentMode: .fill)
//                        .frame(width: 120, height: 120)
//                        .clipShape(Circle())
//                } else {
//                    Button(action: {
//                        self.showImagePicker = true
//                    }) {
//                        Image(systemName: "person.crop.circle.fill")
//                            .resizable()
//                            .aspectRatio(contentMode: .fill)
//                            .frame(width: 120, height: 120)
//                            .foregroundColor(.gray)
//                    }
//                    .buttonStyle(BorderlessButtonStyle())
//                }
//            }
//            Button("Register") {
//                // Get the user input from text fields or other input views
//                let firstName = $firstName.wrappedValue
//                let lastName = $lastName.wrappedValue
//                let email = $email.wrappedValue
//                let mobileNumber = $mobileNumber.wrappedValue
//                let gender = $gender.wrappedValue
//                let profileImageURL = "" // set to empty string for now
//                
//                // Validate the input and show error messages if necessary
//                if firstName.isEmpty || lastName.isEmpty || email.isEmpty || mobileNumber.isEmpty || gender.isEmpty {
//                    // Show an error message to the user
//                    // ...
//                    errorTitle = "Error"
//                                errorMessage = "Please fill in all required fields."
//                                showErrorAlert = true
//                    return
//                }
//                
//                // Create a new user object and save it to Firestore
//                let newUser = user(firstName: firstName, lastName: lastName, dateOfBirth: Date(), email: email, mobileNumber: mobileNumber, gender: gender, profileImageURL: profileImageURL, uid: nil)
//                addUserToFirestore(user: newUser)
//                presentationMode.wrappedValue.dismiss()
//                
//                // Show a success message to the user
//                // ...
//            }
////            Button("Register") {
////                // Handle user registration
////            }
//        }.alert(isPresented: $showErrorAlert) {
//            Alert(title: Text(errorTitle), message: Text(errorMessage), dismissButton: .default(Text("OK")))
//        }
//        .navigationBarTitle("Registration Form")
//        
//        .sheet(isPresented: $showImagePicker) {
//            ImagePicker(image: self.$profileImage, sourceType: self.sourceType)
//            
//        }
//    }
//}
//
//struct ImagePicker: UIViewControllerRepresentable {
//    @Environment(\.presentationMode) var presentationMode
//    @Binding var image: UIImage?
//
//    var sourceType: UIImagePickerController.SourceType = .photoLibrary
//
//    func makeUIViewController(context: UIViewControllerRepresentableContext<ImagePicker>) -> UIImagePickerController {
//        let picker = UIImagePickerController()
//        picker.sourceType = sourceType
//        picker.delegate = context.coordinator
//        return picker
//    }
//
//    func updateUIViewController(_ uiViewController: UIImagePickerController, context: UIViewControllerRepresentableContext<ImagePicker>) {}
//
//    func makeCoordinator() -> Coordinator {
//        Coordinator(self)
//    }
//
//    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
//        let parent: ImagePicker
//
//        init(_ parent: ImagePicker) {
//            self.parent = parent
//        }
//
//        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
//            if let image = info[.originalImage] as? UIImage {
//                parent.image = image
//            }
//            parent.presentationMode.wrappedValue.dismiss()
//        }
//
//        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
//            parent.presentationMode.wrappedValue.dismiss()
//        }
//    }
//}
//struct RegistrationFormView_Previews: PreviewProvider {
//    static var previews: some View {
//        RegistrationFormView()
//    }
//}
