////
////  AddTour.swift
////  BookYourGuide
////
////  Created by Samira Omer on 16/05/2023.
////
//
//import SwiftUI
//
//struct AddTour: View {
//    var body: some View {
//        VStack{
//            Text("Add a Tour").font(.title).fontWeight(.semibold)
//               TourCategory()
//        }}
//}
//
//
//
//struct TourCategory: View{
//
//    @State private var tourName = ""
//
//    @State private var description = ""
//    @State private var TourstartandEndtime = ""
//    @State private var tourPrice = ""
//    @State private var tourCategory = ""
//    @State private var tourActivities = ""
//
//    @State private var showImagePicker = false
//    @State private var sourceType: UIImagePickerController.SourceType = .photoLibrary
//    @State private var profileImage: UIImage?
//    var body: some View {
//        VStack{
//            Form {
//
//                Section(header: Text("Tour Information")) {
//                    TextField("Tour Name", text: $tourName)
//                    TextField("Description", text: $description)
//                    TextField("Tour start and end time ", text: $TourstartandEndtime )
//                    TextField("Tour Price", text: $tourPrice)
//                    Picker("Tour Category", selection: $tourCategory) {
//                        Text("Culture").tag("Culture")
//                        Text("Adventure").tag("Adventure")
//                        Text("Festival").tag("Festival")}
//                    TextField("Tour Activities", text: $tourActivities)
//                }
//
//                Section(header: Text("Tour Pictures")) {
//                    if let image = profileImage {
//                        Image(uiImage: image)
//                            .resizable()
//                            .aspectRatio(contentMode: .fill)
//                            .frame(width: 120, height: 120)
//                            .clipShape(Circle())
//                    } else {
//                        Button(action: {
//                            self.showImagePicker = true
//                        }) {
//                            Image(systemName: "photo.on.rectangle.angled")
//                                .resizable()
//                                .aspectRatio(contentMode: .fit)
//                                .frame(width: 120, height: 120, alignment: .center)
//                                .foregroundColor(.gray)
//                        }
//                        .buttonStyle(BorderlessButtonStyle())
//                    }
//                } }.sheet(isPresented: $showImagePicker) {
//                    ImagePicker(image: self.$profileImage, sourceType: self.sourceType)
//                }
//        }
//    }
//}
//struct AddTour_Previews: PreviewProvider {
//    static var previews: some View {
//        AddTour()
//    }
//}
