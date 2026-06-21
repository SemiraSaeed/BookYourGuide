////
////  MainPageforTourGuide.swift
////  BookYourGuide
////
////  Created by Samira Omer on 04/06/2023.
////
//
//import SwiftUI
//
//struct MainPageforTourGuide: View {
//    
////    @State private var selectedType: String = "All"
////    @State private var tours: [Tour] = []
//    @State private var showSignInView = false
//    let user: Userobj
//
//    var body: some View {
//
////            NavigationView{
//        ScrollView{
//            VStack( alignment: .leading){
//                //MARK: Image
//                ZStack(alignment: .topTrailing){
//                    Image("img1")
//                        .resizable()
//                        .scaledToFill()
//                    
//                        .frame(width: UIScreen.main.bounds.width / 1 ).edgesIgnoringSafeArea(.top)
//                    NavigationLink(destination: ProfileView(
//                        
//                        //                            showSignInView: .constant(false)
//                        user: user))
//                    {
//                        
//                        ZStack {
//                            Image(systemName: "person.crop.circle")
//                                .foregroundColor(.white)
//                                .font(.title)
//                                .padding(.vertical, 4)
//                                .padding(.trailing)
//                            NavigationLink(destination: ProfileView(
//                                //                                                            showSignInView: $showSignInView,
//                                user: user)) {
//                                    EmptyView()
//                                }
//                                .frame(width: 44, height: 44)
//                        }
//                    }
//                    
//                    
//                }
//                //                    Spacer()
//                VStack{
//                    Text("Culture")
//                    //                        ToursList(selectedType: selectedType, toursList: [])
//                    Text("Adventure")
//                    Text("Festival")
//                }}
//        }
//             .navigationViewStyle(StackNavigationViewStyle()).navigationTitle("") .navigationBarHidden(true)
//                .navigationBarBackButtonHidden(true)
//            
//        .edgesIgnoringSafeArea(.top)
//        
//    }
//       
//   
//    
//}
//    
//
//
//struct MainPageforTourGuide_Previews: PreviewProvider {
//            static var previews: some View {
//                NavigationStack{
//                    
//                    let user = Userobj(firstName: "John", lastName: "Doe", dateOfBirth: Date(), email: "john.doe@example.com", mobileNumber: "1234567890", gender: "Male", profileImageURL: "nil", iDImageSelected: "", licenseImageSelected: "", uid: "123")
//                    
//                    MainPageforTourGuide(user: user)}
//        }
//}
