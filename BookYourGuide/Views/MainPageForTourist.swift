////
////  MainPage.swift
////  BookYourGuide
////
////  Created by Samira Omer on 16/05/2023.
////
//
//import SwiftUI
//
//struct MainPageForTourist: View {
//    @State private var hasLoggedInWithApple = false // Add a boolean variable
//    @State private var hasNavigatedToFirstView = false
//    @State private var shouldNavigateToSecondView = false
//    @State private var selectedType: String = "All"
//    @State private var tours: [Tour] = []
//    let user: Userobj
////    let myUserObject = user(firstName: "John", lastName: "Doe", dateOfBirth: Date(), email: "john.doe@example.com", mobileNumber: "1234567890", gender: "Male", profileImageURL: "nil", iDImageSelected: "", licenseImageSelected: "", uid: "123")
//    var body: some View {
////        NavigationView{
//            ScrollView{
//                VStack( alignment: .leading){
//                    //MARK: Image
//                    ZStack(alignment: .topTrailing){
//                        Image("img1")
//                            .resizable()
//                            .scaledToFill()
//
//                            .frame(width: UIScreen.main.bounds.width / 1 ).ignoresSafeArea()
////                        _
//                        NavigationLink(destination: ProfileView(user: user)
//
////                                        AuthenticationWithAppleView2(showSignInView: .constant(false))
//                        )
//                        {
//
//                            Image(systemName: "person.crop.circle").foregroundColor(.white).font(.title).padding(.vertical, 44).padding(.trailing)
//
//                        }
//
//                        //MARK: important
//
////                        Button("\(Image(systemName: "person.crop.circle"))"){
////                                                    if hasNavigatedToFirstView {
////                                                        shouldNavigateToSecondView = true
////                                                    } else {
////                                                        hasNavigatedToFirstView = true
////                                                    }
////                                                }
////                                                .disabled(hasNavigatedToFirstView && !shouldNavigateToSecondView)
////                                                .sheet(isPresented: Binding(
////                                                    get: { shouldNavigateToSecondView },
////                                                    set: { newValue in
////                                                        shouldNavigateToSecondView = false
////                                                    }
////                                                )) {
////                                                    if shouldNavigateToSecondView {
////                                                        ProfileView(showSignInView: .constant(false), user: myUserObject)
////                                                    } else {
////                                                        AuthenticationWithAppleView2(showSignInView: .constant(false))
////                                                    }
////                                                }.foregroundColor(.white).font(.title).padding(.vertical, 44).padding(.trailing)
//
//
//
//                    }
////                    Spacer()
//                    VStack{
//                        Text("Culture")
//                        ToursList(selectedType: selectedType, toursList: [])
//                        Text("Adventure")
//                        Text("Festival")
//                    }
//
//                }.navigationBarBackButtonHidden(true)
//
//            }
//        .ignoresSafeArea()
//    }
//
//
//
//}
//
//
//
//
////        NavigationLink(destination: AddTourView() ){
////            Text(" Add tour")
////        }
////        NavigationLink(destination: RegistrationFormView() ){
////            Text(" RegistrationForm View")
////        }
////        NavigationLink(destination: ToursView() ){
////            Text(" Tours View")
////        }
////
////
////
////
////}
//
//struct Category: View{
//    let text: String
//    var body: some View {
//        VStack{
//            Text(text).font(.title).fontWeight(.semibold)
//
//
//        }
//    }
//}
//struct CategoryView: View{
//    let text: String
//    let image: String
//    var body: some View {
//        VStack(alignment: .leading){
//            Image(image)
//                .resizable()
//                .cornerRadius(15)
//                .frame(width: 295, height: 205)
//
//            Text(text).font(.title2).fontWeight(.medium).foregroundColor(Color.black)
//
//        }
//        .frame(width: 295, height: 452)
//    }
//
//}
//struct MainPageForTourist_Previews: PreviewProvider {
////    let user: user
//    static var previews: some View {
//        let user = Userobj(firstName: "John", lastName: "Doe", dateOfBirth: Date(), email: "john.doe@example.com", mobileNumber: "1234567890", gender: "Male", profileImageURL: "nil", iDImageSelected: "", licenseImageSelected: "", uid: "123")
//        NavigationStack{
//
//            MainPageForTourist(user: user)
//
//        }
//    }
//}
