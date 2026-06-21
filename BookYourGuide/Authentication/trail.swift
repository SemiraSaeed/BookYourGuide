//
//  trail.swift
//  BookYourGuide
//
//  Created by Samira Omer on 24/05/2023.
//

import SwiftUI
import Firebase
import FirebaseFirestore
struct TextFieldComponent: View {
    var label:String
    @Binding var text:String
   
    var body: some View{
        TextField(label, text: $text)
            .multilineTextAlignment(.leading)
            .padding()
            .frame(width: 370, height: 50)
            .background(Color("TextFieldBackgroundColor"))
            .cornerRadius(10)
            .foregroundColor (.black)
            .font (.body)
        
    }
}
struct AuthenticationWithAppleView2: View {
//    let user: user
//    var profileVM: ProfileViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var navigateToMainPage = false
    @StateObject private var viewModel = AuthenticationViewModel()
//    @Binding var showSignInView: Bool
    @State private var hasLoggedInWithApple = false
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var password = ""
//    @State private var mobileNumber = ""
    @State private var gender = ""
    @State private var showErrorAlert = false
    @State private var errorTitle = ""
    @State private var errorMessage = ""
    //Select Date
    @State var birthDate = Date()
    
    //add Image
    @State var changeImage = false
    @State var openCamera = false
    //    @State var imageSelected = UIImage()
    @State var iDImageSelected = UIImage()
    @State var licenseImageSelected = UIImage()
    @State var selectedDate = Date()
    @State var textFieldText: String = ""
    @State private var profileImage: UIImage?
    var body: some View {
        ZStack{
            // Background image and rectangle
            Color("Wbackground")
                .edgesIgnoringSafeArea(.all)
            ScrollView{
                VStack{
                    if hasLoggedInWithApple {
                        
                        SignUpView()
                        // Registration form
//                        ScrollView {
//                            VStack(spacing: 20) {
//                                Group{
//                                    Text("First Name")
//                                        .font(.headline)
//                                        .fontWeight(.semibold)
//                                        .frame(maxWidth: .infinity, alignment: .leading)
//                                    TextFieldComponent(label: "First Name", text: $firstName)
//
//                                    Text("Last Name")
//                                        .font(.headline)
//                                        .fontWeight(.semibold)
//                                        .frame(maxWidth: .infinity, alignment: .leading)
//                                    TextFieldComponent(label: "Last Name", text: $lastName)
//
//                                    Text("Email")
//                                        .font(.headline)
//                                        .fontWeight(.semibold)
//                                        .frame(maxWidth: .infinity, alignment: .leading)
//                                    TextFieldComponent(label: "Email", text: $email)
//
//                                    Text("Password")
//                                        .font(.headline)
//                                        .fontWeight(.semibold)
//                                        .frame(maxWidth: .infinity, alignment: .leading)
//                                    TextFieldComponent(label: "Password", text: $password)
//
//                                    Text("Mobile Number ")
//                                        .font(.headline)
//                                        .fontWeight(.semibold)
//                                        .frame(maxWidth: .infinity, alignment: .leading)
//                                    TextFieldComponent(label: "+966", text: $mobileNumber)
//                                }
//                                Group{
//                                    Text("Gender")
//                                        .font(.headline)
//                                        .fontWeight(.semibold)
//                                        .frame(maxWidth: .infinity, alignment: .leading)
//                                    RadioButtonGroup(items: ["Male", "Female"], selectedId: $gender)
//
//                                }
//                                Group{
//                                    Text("Your Birth Date")
//                                        .font(.headline)
//                                        .fontWeight(.semibold)
//                                        .frame(maxWidth: .infinity, alignment: .leading)
//                                    DatePicker("Your birth date", selection: $selectedDate, displayedComponents: .date)
//                                        .multilineTextAlignment(.leading)
//                                        .padding()
//                                        .frame(width: 370, height: 50)
//                                        .background(Color("TextFieldBackgroundColor"))
//                                        .cornerRadius(10)
//                                        .foregroundColor (.gray)
//                                        .font (.body)
//
//
//                                    // Photo
//                                    Text("Add Your ID")
//                                        .font(.headline)
//                                        .fontWeight(.semibold)
//                                        .frame(maxWidth: .infinity, alignment: .leading)
//                                    PhotoPicker(imageSelected: $iDImageSelected)
//
//                                    Text("Add Your License")
//                                        .font(.headline)
//                                        .fontWeight(.semibold)
//                                        .frame(maxWidth: .infinity, alignment: .leading)
//                                    PhotoPicker(imageSelected: $licenseImageSelected)
//
//
////                                    Button(action: {
////                                    }, label: {
////                                        Text ("Sign Up" .uppercased () )
////                                            .fontWeight(/*@START_MENU_TOKEN@*/.semibold/*@END_MENU_TOKEN@*/)
////                                            .padding ()
////                                            .frame(width: 140, height: 46)
////                                            .background (Color("Brown1").cornerRadius (10))
////                                            .foregroundColor(.white)
////
////                                    })
////                                    .padding(.top)
////                                    .frame(maxWidth: .infinity, alignment: .center)
//                                }
//                                //                                TextField("First Name", text: $firstName)
//                                //                                TextField("Last Name", text: $lastName)
//                                //                                TextField("Email", text: $email)
//                                //                                TextField("Mobile Number", text: $mobileNumber)
//                                //                                TextField("Gender", text: $gender)
//                                Button("Register") {
//                                    // Get the user input from text fields or other input views
//                                    let firstName = self.firstName
//                                    let lastName = self.lastName
//                                    let email = self.email
//                                    let mobileNumber = self.mobileNumber
//                                    let gender = self.gender
//                                    let profileImageURL = "" // set to empty string for now
//
//                                    // Validate the input and show error messages if necessary
//                                    if firstName.isEmpty || lastName.isEmpty || email.isEmpty || mobileNumber.isEmpty || gender.isEmpty {
//                                        // Show an error message to the user
//                                        errorTitle = "Error"
//                                        errorMessage = "Please fill in all required fields."
//                                        showErrorAlert = true
//                                        return
//                                    }
//
//                                    // Create a new user object and save it to Firestore
//                                    let newUser = BookYourGuide.user(firstName: firstName, lastName: lastName, dateOfBirth: Date(), email: email, mobileNumber: mobileNumber, gender: gender, profileImageURL: profileImageURL, iDImageSelected: "", licenseImageSelected: "", uid: "nil")
//                                    addUserToFirestore(user: newUser)
//                                    navigateToMainPage = true
//
////                                    presentationMode.wrappedValue.dismiss()
//
//                                    // Show a success message to the user
//                                    // ...
//                                }.padding().fontWeight(/*@START_MENU_TOKEN@*/.semibold/*@END_MENU_TOKEN@*/)
//                                    .padding ()
//                                    .frame(width: 140, height: 46)
//                                    .background (Color("Brown1").cornerRadius (10))
//                                    .foregroundColor(.white)
//                                NavigationLink(destination: TGProfile(), isActive: $navigateToMainPage) {
//                                    EmptyView()
//                                }
//                            }.padding(.horizontal)
//                        }
                    } else {
                        // Sign in with Apple button
                        Button(action: {
                            Task{
                                do{
                                    try await viewModel.signInApple()
                                }
                                catch{
                                    print(error)
                                }
                            }
                        }, label: {
                            SignInWithAppleButtonViewRepresentable(type: .default, style: .black)
                                .allowsHitTesting(false)
                        }).padding(.horizontal).frame(width: 405, height: 55)
                            .onChange(of: viewModel.didSignInWithApple){  newValue in
                                if newValue {
                                    hasLoggedInWithApple = true
//                                    showSignInView = false
                                }
                            }.padding()
                    }
                    
                    
                    
                }
                
            }
        }
        .onAppear {
            checkLoggedInWithApple()
        }
        .alert(isPresented: $showErrorAlert) {
            Alert(title: Text(errorTitle), message: Text(errorMessage), dismissButton: .default(Text("OK")))
        }
    }
    
    private func checkLoggedInWithApple() {
        if viewModel.hasLoggedInWithApple {
            hasLoggedInWithApple = true
//            showSignInView = false
        }
    }
    
//    func addUserToFirestore(user: user) {
//        let db = Firestore.firestore()
//        
//        let data = [
//            "firstName": user.firstName,
//            "lastName": user.lastName,
//            "dateOfBirth": user.dateOfBirth,
//            "email": user.email,
//            "mobileNumber": user.mobileNumber,
//            "gender": user.gender,
//            "profileImageURL": user.profileImageURL,
//            "iDImageSelected": user.iDImageSelected,
//            "licenseImageSelected": user.licenseImageSelected
//        ] as [String : Any]
//        
//        db.collection("users").addDocument(data: data) { error in
//            if let error = error {
//                print("Error adding document: \(error)")
//            } else {
//                print("Document added")
//            }
//        }
//    }
}
// Photo Component
struct PhotoPicker: View{
    
    @State var changeImage = false
    @State var openCamera = false
    @Binding var imageSelected: UIImage
    @State private var profileImageURL: UIImage?
    @State private var showImagePicker = false
    var body: some View{
        Button(action: {
            openCamera = true
        }, label: {
            ZStack{
                Rectangle()
                    .foregroundColor(Color("TextFieldBackgroundColor"))
                    .frame(width: 370, height: 160)
                    .cornerRadius(10)

                Image(uiImage: imageSelected)
                    .resizable()
                    .frame(width: 360,height: 160)
                    .padding(0)
                if !changeImage {
                    
                    Text("Add photo +")
                        .font(.system(size: 20).bold())
                        .foregroundColor(/*@START_MENU_TOKEN@*/Color("Brown1")/*@END_MENU_TOKEN@*/)
                }
            }
        })
        .sheet(isPresented: $openCamera, onDismiss: {
            changeImage = imageSelected.size.width != 0
        }){
            ImagePicker( image: $profileImageURL, sourceType: .photoLibrary)
        }
        
        if imageSelected.size.width != 0{
            Button(action:{
                imageSelected = UIImage()
                changeImage = false
            }, label: {
                Text("Remove Photo")
                    .fontWeight(.medium)
                    .foregroundColor(.red)
                    .padding(/*@START_MENU_TOKEN@*/.leading, 250.0/*@END_MENU_TOKEN@*/)
            })
        }
    }
}

struct trail_Previews: PreviewProvider {
   
    static let ProfileVM = ProfileViewModel(user: user.data)

    static var previews: some View {
        let user = user(firstName: "John", lastName: "Doe", dateOfBirth: Date(), email: "john.doe@example.com", mobileNumber: "1234567890", gender: "Male", profileImageURL: "nil", iDImageSelected: "", licenseImageSelected: "", uid: "123")
        AuthenticationWithAppleView2()
    }
}
