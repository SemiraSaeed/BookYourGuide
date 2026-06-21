////
////  ToursListView.swift
////  BookYourGuide
////
////  Created by Samira Omer on 22/05/2023.
////
//
//import SwiftUI
//import Firebase
//import FirebaseFirestore
//
//struct ToursCatListView: View {
//    @StateObject private var viewModel = ToursListViewModel()
//
//    var body: some View {
//        NavigationView {
//            ScrollView {
//                Section(header: Text("Culture")) {
//                    if viewModel.cultureTours.isEmpty {
//                        Text("No tours available")
//                    } else {
//                        ToursListView(tours: viewModel.cultureTours)
//                    }
//                }
//
//                Section(header: Text("Adventure")) {
//                    if viewModel.adventureTours.isEmpty {
//                        Text("No tours available")
//                    } else {
//                        ToursListView(tours: viewModel.adventureTours)
//                    }
//                }
//
//                Section(header: Text("Festival")) {
//                    if viewModel.festivalTours.isEmpty {
//                        Text("No tours available")
//                    } else {
//                        ToursListView(tours: viewModel.festivalTours)
//                    }
//                }
//            }
//            .navigationTitle("Tours")
//            .onAppear {
//                viewModel.fetchTours()
//            }
//        }
//    }
//}
//
//struct ToursListView: View {
//    let tours: [Tour]
//    
//    var body: some View {
//        ScrollView(.horizontal, showsIndicators: false) {
//            HStack {
//                ForEach(tours) { tour in
//                    TourCardView(tour: tour)
//                        .padding(.horizontal, 8)
//                }
//            }
//        }
//        .frame(height: 200)
//    }
//}
//struct TourCardView: View {
//    let tour: Tour
//    var body: some View {
//        VStack(alignment: .leading) {
//            ZStack(alignment: .bottomTrailing) {
//                Image( tour.profileImageURL)
//                Text(tour.tourName)
//                    .foregroundColor(.white)
//                    .font(.headline)
//                    .padding(8)
//                    .background(Color.black.opacity(0.7))
//            }
//            .frame(height: 150)
//            .cornerRadius(8)
//            .padding(.bottom, 8)
//            
//            Text(tour.description)
//                .font(.subheadline)
//                .foregroundColor(.secondary)
//        }
//        .padding()
//        .background(Color.white)
//        .cornerRadius(8)
//        .shadow(radius: 4)
//    }
//    
//}
//class ToursListViewModel: ObservableObject {
//    @Published var cultureTours: [Tour] = []
//    @Published var adventureTours: [Tour] = []
//    @Published var festivalTours: [Tour] = []
//
//    private var db = Firestore.firestore()
//
//    func fetchTours() {
//        db.collection("tours").getDocuments { snapshot, error in
//            guard let documents = snapshot?.documents else {
//                print("Error fetching tours: \(error?.localizedDescription ?? "Unknown error")")
//                return
//            }
//
//            var cultureTours: [Tour] = []
//            var adventureTours: [Tour] = []
//            var festivalTours: [Tour] = []
//
//            for document in documents {
//                do {
//                    let tour = try document.data(as: Tour.self)
//
//                    switch tour.type {
//                    case "Culture":
//                        cultureTours.append(tour)
//                    case "Adventure":
//                        adventureTours.append(tour)
//                    case "Festival":
//                        festivalTours.append(tour)
//                    default:
//                        break
//                    }
//                } catch let error {
//                    print("Error decoding tour data: \(error)")
//                }
//            }
//
//            self.cultureTours = cultureTours
//            self.adventureTours = adventureTours
//            self.festivalTours = festivalTours
//        }
//    }
//}
//struct ToursListView_Previews: PreviewProvider {
//    
//    static var previews: some View {
//        
//       
//        ToursListView(tours: Tour(id: "Example Tour", tourName: "200SAR", type: "Example Type", description: "Example Description", createdBy: "Example User", tourPrice: "Starts at 5 and ends at 8", TourstartandEndtime: "tourCategory", tourCategory: "tourActivities", tourActivities: "tourActivities", profileImageURL: ""  ))
//    }
//}
