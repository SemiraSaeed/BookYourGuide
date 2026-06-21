//
//  toursView.swift
//  BookYourGuide
//
//  Created by Samira Omer on 17/05/2023.
//
import Firebase
import SwiftUI
import FirebaseFirestore
import FirebaseCore
import FirebaseFirestoreSwift

struct AddTourView: View {
    @Environment(\.presentationMode) var presentationMode
    
    
    
    @State private var tourName = ""
    @State private var type: String = "Culture"
    @State private var description: String = ""
    @State private var TourstartandEndtime = ""
    @State private var date = ""
    @State private var tourPrice = ""
    @State private var tourCategory = ""
    @State private var tourActivities = ""
    @State private var groupORprivate = ""
    
    @State private var showImagePicker = false
    @State private var sourceType: UIImagePickerController.SourceType = .photoLibrary
    @State private var profileImage: UIImage?
    @State private var showErrorAlert = false
    @State private var errorTitle = ""
    @State private var errorMessage = ""
    @State var tourImageURL = UIImage()
    
    var body: some View {
        ZStack{
            // Background image and rectangle
            Color("Wbackground")
                .edgesIgnoringSafeArea(.all)
            
            //            Form {
            ScrollView {
                VStack(spacing: 20) {
                    Group{
                        Text("Tour Name")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        TextFieldComponent(label: "Tour Name", text: $tourName).padding(.horizontal)
                        
                        Text("Description")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ZStack{
                            
                            
                            
                            Rectangle().frame(width: 370, height: 50)
                                .foregroundColor(Color("TextFieldBackgroundColor"))
                                .cornerRadius(10)
                            TextField("Description", text: $description, axis: .vertical) .lineLimit(4).padding(.leading,29)
                        }
                        
                        //                                .padding(.top).frame(height: 99 , alignment: .top).background(Color("TextFieldBackgroundColor"))
                        //                                .cornerRadius(10).multilineTextAlignment(.leading).padding(.horizontal)
                        //
                        
                        
                        Text("Tour start and end time")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        TextFieldComponent(label: "Tour start and end time", text: $TourstartandEndtime)
                        
                        Text("Date")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        TextFieldComponent(label: "Tour Date", text: $date)
                        
                        Text("Price")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        TextFieldComponent(label: "Tour Price", text: $tourPrice)
                    }
                    Group{
                        Text("Tour Category")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ZStack{
                            Rectangle().frame(width: 370, height: 50)
                                .foregroundColor(Color("TextFieldBackgroundColor"))
                                .cornerRadius(10)
                            Picker("Tour Category", selection: $tourCategory) {
                                Text("Culture").tag("Culture")
                                Text("Adventure").tag("Adventure")
                                Text("Festival").tag("Festival")}}
                        Text(" Tour Type")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ZStack{
                            Rectangle().frame(width: 370, height: 50)
                                .foregroundColor(Color("TextFieldBackgroundColor"))
                                .cornerRadius(10)
                            Picker("Group or Private Tour", selection: $groupORprivate) {
                                Text("Group").tag("Group")
                                Text("Private").tag("Private")}}
                        Text("Tour Activities")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ZStack{
                            
                            Rectangle().frame(width: 370, height: 50)
                                .foregroundColor(Color("TextFieldBackgroundColor"))
                                .cornerRadius(10)
                            TextField("Tour Activities", text: $tourActivities, axis: .vertical) .lineLimit(4).padding(.leading,29)
                            
                            
                        }
                        
                        
                        Text("Image")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        PhotoPicker(imageSelected: $tourImageURL)
                        if let image = profileImage {
                            Image(uiImage: image)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 120, height: 120)
                                .clipShape(Rectangle())
                        } else {
                            Button(action: {
                                self.showImagePicker = true
                            }) {
                                ZStack{
                                    Rectangle().frame(width: 370, height: 150)
                                        .foregroundColor(Color("TextFieldBackgroundColor"))
                                        .cornerRadius(10)
                                    Text("+ Add Image")
                                }
                            }
                            .buttonStyle(BorderlessButtonStyle())
                        }
                        
                        
                    }
                    
                }.padding(.horizontal, 166)
                
                
                
                
                
            }.padding().alert(isPresented: $showErrorAlert) {
                Alert(title: Text(errorTitle), message: Text(errorMessage), dismissButton: .default(Text("OK")))}
            .navigationTitle("Add Tour")
            
            //                .navigationBarTitleDisplayMode(.inline)
            
        }.toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Done") {
                    if tourName.isEmpty || description.isEmpty || TourstartandEndtime.isEmpty || tourPrice.isEmpty || tourCategory.isEmpty {
                        // Show an error message to the user
                        // ...
                        errorTitle = "Error"
                        errorMessage = "Please fill in all required fields."
                        showErrorAlert = true
                    }else{
                        
                        addTourToUserCollection(userId: "", tourName: "", tourDescription: "")
                        presentationMode.wrappedValue.dismiss()
                        return
                    }}
                .foregroundColor(Color("Brown1"))
            }}
        
        
    }
    
   
    
    func addTourToUserCollection(userId: String, tourName: String, tourDescription: String) {
      let db = Firestore.firestore()
      let tour = ["name": tourName, "description": tourDescription]

      db.collection("users").document(userId).collection("tours").addDocument(data: tour) { error in
        if let error = error {
          print("Error adding document: \(error)")
        } else {
          print("Document added")
        }
      }
    }
}
struct Tour: Codable, Identifiable {
    @DocumentID var id: String?
    var tourName: String
    var type: String
    var description: String
    var createdBy: String
    var date: String
    var tourPrice: String
    var TourstartandEndtime: String
    var tourCategory: String
    var groupORprivate: String
    var tourActivities: String
    var tourImageURL: String
    var createdAt: Timestamp?

    private enum CodingKeys: String, CodingKey {
        case id
        case tourName
        case type
        case description
        case date
        case createdBy
        case tourPrice
        case TourstartandEndtime
        case tourCategory
        case groupORprivate
        case tourActivities
        case tourImageURL
    }

}

struct ToursView: View {
    @State private var selectedType: String = "All"
    @State private var tours: [Tour] = []
    var body: some View {
        NavigationView {
            VStack {



                ToursList(selectedType: selectedType, toursList: [])
            }
            .navigationTitle("Tours")
        }
    }
}

struct CategoryView3: View{
    let text: String
    let image: String
    var body: some View {
        VStack(alignment: .leading){
            Image(image)
                .resizable()
                .cornerRadius(15)
                .frame(width: 295, height: 205)

            Text(text).font(.title2).fontWeight(.medium).foregroundColor(Color.black)

        }
        .frame(width: 295, height: 452)
    }

}
struct ToursList: View {
    let selectedType: String
    //    var selectedCategory: String
    //  @State private var tours: [Tour] = []
    var toursList: [Tour]
    @State private var profileImage: UIImage?
    var body: some View {
        ScrollView(.horizontal){
            List(toursList.filter { selectedType == "All" ? true : $0.tourCategory == selectedType })  { tour in
                NavigationLink(destination: TourDetailView(tour: tour)) {
                    CategoryView3(text: "tourlist", image: "img")
                    
                }
            }
            .onAppear {
                //                getToursForUser(userId: "", completion: "")
                getToursForUser(userId: "USER_ID") { tours in
                    // Do something with the tours array
                    if tours.isEmpty {
                        // Handle empty tours array
                    } else {
                        // Display tours in a list or collection view
                        List(tours) { tour in
                            Text(tour.tourName)
                            Text(tour.description)
                            // Add more views to display additional tour information
                        }
                    }
                }
            }}
        
    }
    //
    
    
    
    
    
    func getToursForUser(userId: String, completion: @escaping ([Tour]) -> Void) {
        let db = Firestore.firestore()
        
        db.collection("users").document(userId).collection("tours").getDocuments { snapshot, error in
            if let error = error {
                print("Error getting documents: \(error)")
                completion([])
                return
            }
            
            let tours = snapshot?.documents.compactMap { document -> Tour? in
                let data = document.data()
                let tourId = document.documentID
                
                return Tour(
                    tourName: data["name"] as? String ?? "",
                    type: data["type"] as? String ?? "",
                    description: data["description"] as? String ?? "",
                    createdBy: data["createdBy"] as? String ?? "",
                    date: data["date"] as? String ?? "",
                    tourPrice: data["tourPrice"] as? String ?? "",
                    TourstartandEndtime: data["TourstartandEndtime"] as? String ?? "",
                    tourCategory: data["tourCategory"] as? String ?? "",
                    groupORprivate: data["groupORprivate"] as? String ?? "",
                    tourActivities: data["tourActivities"] as? String ?? "",
                    tourImageURL: data["tourImageURL"] as? String ?? ""
                    
                )
            }
            
            completion(tours ?? [])
        }
    }
    
}
//    func getToursForUser(userId: String, completion: @escaping ([Tour]) -> Void) {
//      let db = Firestore.firestore()
//
//      db.collection("users").document(userId).collection("tours").getDocuments { snapshot, error in
//        if let error = error {
//          print("Error getting documents: \(error)")
//          completion([])
//          return
//        }
//
//        var tours: [Tour] = []
//
//        for document in snapshot?.documents ?? [] {
//          do {
//            if let tour = try document.data(as: Tour.self) {
//              tours.append(tour)
//            }
//          } catch let error {
//            print("Error decoding tour: \(error)")
//          }
//        }
//
//        completion(tours)
//      }
//    }
    


        //  }
        // Define an enum to represent the different tour categories
//        enum TourCategory: String {
//            case culture
//            case adventure
//            case festival
//            case groupTour
//            case privateTour
//        }
//
//        // Define a method to get the tours grouped by category
//        func getToursGroupedByCategory(completion: @escaping ([TourCategory: [Tour]]) -> Void) {
//            let db = Firestore.firestore()
//            db.collection("tours").getDocuments() { (querySnapshot, error) in
//                if let error = error {
//                    print("Error getting tours: \(error)")
//                    completion([:])
//                } else {
//                    var toursByCategory: [TourCategory: [Tour]] = [:]
//                    for document in querySnapshot!.documents {
//                        do {
//                            let tour = try document.data()
//                            print(type(of: document)) // should print "DocumentSnapshot"
//                            if let data = document.data(), let category = data["category"] as? String, let tourCategory = TourCategory(rawValue: category) {
//                                // Check if a valid category can be created from the category string
//                                if toursByCategory[tourCategory] == nil {
//                                    // If no array exists for the category, create a new array and add it to the dictionary
//                                    toursByCategory[tourCategory] = [Tour]()
//                                }
//                                // Create a new tour object from the Firestore data and add it to the array for the current category
//                                if let tour = try? Firestore.Decoder().decode(Tour.self, from: data) {
//                                    toursByCategory[tourCategory]?.append(tour)
//                                }
//                            }
////                            if let category = TourCategory(rawValue: tour.category) {
////                                if toursByCategory[category] == nil {
////                                    toursByCategory[category] = [tour]
////                                } else {
////                                    toursByCategory[category]?.append(tour)
////                                }
////                            }
//                        } catch let error {
//                            print("Error decoding tour: \(error)")
//                        }
//                    }
//                    completion(toursByCategory)
//                }
//            }
//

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

//struct toursView_Previews: PreviewProvider {
//    let tour: Tour
//    static var previews: some View {
//        ToursView()
//    }
//}
struct AddTourView_Previews: PreviewProvider {
    static var previews: some View {
        AddTourView()
    }
}
//struct AddTourView_Previews: PreviewProvider {
//    static var previews: some View {
//        ToursView()
//    }
//
//}
