//
//  logo.swift
//  BookYourGuide
//
//  Created by Samira Omer on 11/06/2023.
//


//import SwiftUI
//
//struct logo: View {
//    @State private var isActive = false
//    @State private var size = 0.8
//    @State private var opacity = 0.5
////    @EnvironmentObject var viewModelUser: AuthViewModell
//
//    var body: some View {
//
//
//
//
//        if  isActive {
////
//            Mainpage1()
//               // .preferredColorScheme(.dark)
////            }
//        } else{
//            ZStack {
//                Color("backgroundlogo")
//                    .ignoresSafeArea()
//                VStack{
//                    Image("logo")
//
//                    Text(LocalizedStringKey("تَرحال | Tarhal"))
//
//
//                        .font(.title)
//
//                        .foregroundColor(Color.black)
//                        .padding(.top, 20.0)
//
//                }
//
//
//                .scaleEffect(size)
//                .opacity(opacity)
//                .onAppear{
//                    withAnimation(.easeIn(duration: 1.2)){
//                        self.size = 0.9
//                        self.opacity = 1.0
//                    }
//                }
//
//                VStack {
//
//                    Text(LocalizedStringKey("Choose Tarhal choose Tour Guide"))
//
//                        .font(.title2)
//                        .foregroundColor(Color("text"))
//
//                }
//                .padding(.top, 650.0)
//
////                .scaleEffect(size)
////                .opacity(opacity)
////                .onAppear{
////                    withAnimation(.easeIn(duration: 1.2)){
////                        self.size = 0.9
////                        self.opacity = 1.0
////                    }
////                }
//            }
//        .onAppear {
//            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0){
//                self.isActive = true
//            }
//        }
//        }
//
//
//
//
//
//    }
//
//}
//
//struct logo_Previews: PreviewProvider {
//    static var previews: some View {
//        logo()
//            .preferredColorScheme(.dark)
//    }
//}
