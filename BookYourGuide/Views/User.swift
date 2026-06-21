
//
//  User.swift
//  BookYourGuide
//
//  Created by Samira Omer on 16/05/2023.
//
import SwiftUI
import Firebase
import FirebaseFirestoreSwift
import FirebaseFirestore
import FirebaseCore
import FirebaseAuth
import FirebaseStorage

struct user: Identifiable, Codable {
    @DocumentID var id: String? = UUID().uuidString
    @State var StatusMessage = ""
    //    var id = UUID()
    
    var firstName: String
    var lastName: String
    var dateOfBirth: Date
    var email: String
    var mobileNumber: String
    var gender: String
    var profileImageURL: String?
    var iDImageSelected: String
    var licenseImageSelected: String
    // Add a UID property to the User struct
    var uid: String
    
    //    var age: Int {
    //        let calendar = Calendar.current
    //        let ageComponents = calendar.dateComponents([.year], from: dateOfBirth, to: Date())
    //        return ageComponents.year ?? 0
    //    }
    enum CodingKeys: String, CodingKey {
        case firstName
        case lastName
        case dateOfBirth
        //        case age
        case email
        case mobileNumber
        case gender
        
        case iDImageSelected
        case licenseImageSelected
        case uid // Add a new case for the UID property
    }
    
    static let data =  user(firstName: "John", lastName: "PV1", dateOfBirth: Date(), email: "john.doe@example.com", mobileNumber: "1234567890", gender: "Male", profileImageURL: "nil", iDImageSelected: "", licenseImageSelected: "", uid: "123")
               
}


//struct user: Identifiable, Codable {
//    let id = UUID()
//
//    var firstName: String
//    var lastName: String
//    var dateOfBirth: Date
//    var email: String
//    var mobileNumber: String
//    var gender: String
//    var profileImageURL: String?
//    var iDImageSelected: String
//    var licenseImageSelected: String
//    var uid: String?
//
//    var age: Int {
//        let calendar = Calendar.current
//        let ageComponents = calendar.dateComponents([.year], from: dateOfBirth, to: Date())
//        return ageComponents.year ?? 0
//    }
//
//    enum CodingKeys: String, CodingKey {
//        case firstName
//        case lastName
//        case dateOfBirth
//        case email
//        case mobileNumber
//        case gender
//        case iDImageSelected
//        case licenseImageSelected
//        case uid
//        case profileImageURL
//    }
//
//    init?(from dictionary: [String: Any]) {
//        guard let firstName = dictionary["firstName"] as? String,
//              let lastName = dictionary["lastName"] as? String,
//              let dateOfBirthString = dictionary["dateOfBirth"] as? String,
//              let dateOfBirth = ISO8601DateFormatter().date(from: dateOfBirthString),
//              let email = dictionary["email"] as? String,
//              let mobileNumber = dictionary["mobileNumber"] as? String,
//              let gender = dictionary["gender"] as? String,
//              let iDImageSelected = dictionary["iDImageSelected"] as? String,
//              let licenseImageSelected = dictionary["licenseImageSelected"] as? String,
//              let uid = dictionary["uid"] as? String else {
//            return nil
//        }
//
//        self.firstName = firstName
//        self.lastName = lastName
//        self.dateOfBirth = dateOfBirth
//        self.email = email
//        self.mobileNumber = mobileNumber
//        self.gender = gender
//        self.iDImageSelected = iDImageSelected
//        self.licenseImageSelected = licenseImageSelected
//        self.uid = uid
//        self.profileImageURL = dictionary["profileImageURL"] as? String
//    }
//}

func addUserToFirestore(user: user) {
    @State var StatusMessage = ""
    @State var image: UIImage?
    let db = Firestore.firestore()
    guard let currentUserUID = Auth.auth().currentUser?.uid else {
        print("No authenticated user")
        return
    }
    let data = [
        "firstName": user.firstName,
        "lastName": user.lastName,
        "dateOfBirth": user.dateOfBirth,
        "email": user.email,
        "mobileNumber": user.mobileNumber,
        "gender": user.gender,
        "profileImageURL": user.profileImageURL,
        "IDimageSelected": user.iDImageSelected,
        "uid": currentUserUID
        //    "age": user.age
    ] as [String : Any]
    
    db.collection("users").addDocument(data: data) { error in
        if let error = error {
            print("Error adding document: \(error)")
            //                self.StatusMessage
        } else {
            print("Document added")
        }
        persistImageToStorage()
    }
    func persistImageToStorage(){
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let ref = Storage.storage().reference (withPath: uid)
        guard let imageData = image?.jpegData(compressionQuality: 0.5) else { return }
        ref.putData (imageData, metadata: nil) { metadata, err in
            if let err = err{
                //                    self.StatusMessage = "Failed to push image to Storage: \(err)"
                return
            }
            
            ref.downloadURL { url, err in
                if let err = err {
                    //                        self.StatusMessage = "Failed to retrieve downloadURL: \(err)"
                    return
                }
                
                //                    self.StatusMessage = "Successfully stored image with url: \(url?.absoluteString??"")"
                print (url?.absoluteString)}
        }
    }
}



struct RegistrationFormView: View {
    @Environment(\.presentationMode) var presentationMode
    @StateObject private var viewModel = AuthenticationViewModel()
//    @Binding var showSignInView: Bool
    @State private var hasLoggedInWithApple = false
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var dateOfBirth = Date()
    @State private var email = ""
    @State private var mobileNumber = ""
    @State private var gender = ""
    @State private var profileImage: UIImage?

    @State private var showImagePicker = false
    @State private var sourceType: UIImagePickerController.SourceType = .photoLibrary
    @State private var showErrorAlert = false
    @State private var errorTitle = ""
    @State private var errorMessage = ""
    var body: some View {
        Form {
            Section(header: Text("Personal Information")) {
                TextField("First Name", text: $firstName)
                TextField("Last Name", text: $lastName)
                DatePicker("Date of Birth", selection: $dateOfBirth, displayedComponents: .date)
                Picker("Gender", selection: $gender) {
                    Text("Male").tag("Male")
                    Text("Female").tag("Female")
                   
                }
            }

            Section(header: Text("Contact Information")) {
                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                TextField("Mobile Number", text: $mobileNumber)
                    .keyboardType(.phonePad)
            }

            Section(header: Text("Profile Picture")) {
                if let image = profileImage {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 120, height: 120)
                        .clipShape(Circle())
                } else {
                    Button(action: {
                        self.showImagePicker = true
                    }) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 120, height: 120)
                            .foregroundColor(.gray)
                    }
                    .buttonStyle(BorderlessButtonStyle())
                }
            }
            Button("Register") {
                // Get the user input from text fields or other input views
                let firstName = $firstName.wrappedValue
                let lastName = $lastName.wrappedValue
                let email = $email.wrappedValue
                let mobileNumber = $mobileNumber.wrappedValue
                let gender = $gender.wrappedValue
                let profileImageURL = "" // set to empty string for now
                
                // Validate the input and show error messages if necessary
                if firstName.isEmpty || lastName.isEmpty || email.isEmpty || mobileNumber.isEmpty || gender.isEmpty {
                    // Show an error message to the user
                    // ...
                    errorTitle = "Error"
                                errorMessage = "Please fill in all required fields."
                                showErrorAlert = true
                    return
                }
                
                // Create a new user object and save it to Firestore
                let newUser = user(firstName: firstName, lastName: lastName, dateOfBirth: Date(), email: email, mobileNumber: mobileNumber, gender: gender, profileImageURL: "profileImageURL", iDImageSelected: "iDImageSelected", licenseImageSelected: "licenseImageSelected",uid: "nil")
                addUserToFirestore(user: newUser)
                presentationMode.wrappedValue.dismiss()
                
                // Show a success message to the user
                // ...
            }
//
        }.alert(isPresented: $showErrorAlert) {
            Alert(title: Text(errorTitle), message: Text(errorMessage), dismissButton: .default(Text("OK")))
        }
        .navigationBarTitle("Registration Form")
        
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(image: self.$profileImage, sourceType: self.sourceType)
            
        }
    }
     
        
}

struct ImagePicker: UIViewControllerRepresentable {
    @Environment(\.presentationMode) var presentationMode
    @Binding var image: UIImage?

    var sourceType: UIImagePickerController.SourceType = .photoLibrary

    func makeUIViewController(context: UIViewControllerRepresentableContext<ImagePicker>) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = sourceType
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: UIViewControllerRepresentableContext<ImagePicker>) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: ImagePicker

        init(_ parent: ImagePicker) {
            self.parent = parent
        }

        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage {
                parent.image = image
            }
            parent.presentationMode.wrappedValue.dismiss()
        }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}
struct RegistrationFormView_Previews: PreviewProvider {
    static var previews: some View {
        RegistrationFormView()
    }
}
