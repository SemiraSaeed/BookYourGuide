//
//  TourDetailView.swift
//  BookYourGuide
//
//  Created by Samira Omer on 21/05/2023.
//

import SwiftUI

struct TourDetailView: View {
    let tour: Tour
    
    var body: some View {
        ScrollView{
            VStack(spacing: 0){
                Image("waterwave")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                    .frame(height: UIScreen.main.bounds.height / 3 )
                
                ZStack {
                    Color("Wbackground")
                    
                    VStack{
                        //                        Tour Guide Name & Tour Type
                        
                        Group{
                            
                            Text("Provide By:")
                                .font(.callout)
                                .fontWeight(.regular)
                                .foregroundColor(/*@START_MENU_TOKEN@*/Color("Brown1")/*@END_MENU_TOKEN@*/)
                            //                                .padding( .leading)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            HStack{
                                Text(tour.createdBy)
                                    .font(.headline)
                                    .fontWeight(.bold)
                                    .foregroundColor(/*@START_MENU_TOKEN@*/Color("Brown1")/*@END_MENU_TOKEN@*/)
                                Spacer()
                                Text("Group Tour")
                                    .font(.headline)
                                    .fontWeight(.medium)
                                    .foregroundColor(/*@START_MENU_TOKEN@*/Color("Brown1")/*@END_MENU_TOKEN@*/)
                            }
                            
                            //                        Tour Name
                            Text("Riyadh: Edge of the World Day trip")
                                .font(.title3)
                                .fontWeight(.semibold)
                                .padding(.vertical)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            
                            //                        Tour Description
                            Text("Interested in mountain trekking? You could try ‘Edge of the World’ from bottom to top. Take a magical hiking tour of Edge of the World Day.")
                                .font(.body)
                                .fontWeight(.regular)
                                .padding(.top, -30.0)
                                .padding(.vertical)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        
                        Divider()
                        
                        
                        //                        Start at & Included
                        HStack{
                            Image(systemName:"clock")
                                .foregroundColor(/*@START_MENU_TOKEN@*/Color("Brown1")/*@END_MENU_TOKEN@*/)
                            Text("Start at:")
                                .font(.headline)
                                .fontWeight(/*@START_MENU_TOKEN@*/.semibold/*@END_MENU_TOKEN@*/)
                            Text("4:00pm,")
                                .font(.body)
                                .fontWeight(.regular)
                            Text("Ends at:")
                                .font(.headline)
                                .fontWeight(/*@START_MENU_TOKEN@*/.semibold/*@END_MENU_TOKEN@*/)
                            Text("4:00pm")
                                .font(.body)
                                .fontWeight(.regular)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical)
                        Text("Included:")
                            .font(.headline)
                            .fontWeight(/*@START_MENU_TOKEN@*/.semibold/*@END_MENU_TOKEN@*/)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.bottom, -13.0)
                            .padding(.leading, 20)
                        
                        
                        Text(tour.createdBy).font(.title)
                        //                        NavigationLink(destination: ProfileView(userId: user.id)) {
                        //                            Text("\(user.firstName) \(user.lastName)")
                    }
                    Text(tour.tourName)
                        .font(.title)
                        .padding()
                    
                    Text(tour.type)
                        .font(.subheadline)
                        .padding()
                    
                    Text(tour.description)
                        .padding()
                }.padding(.vertical).padding(.horizontal)
                
            }
        }
    }
}
    


struct TourDetailView_Previews: PreviewProvider {
    static var previews: some View {
        TourDetailView(tour: Tour(id: "Example Tour", tourName: "200SAR", type: "Example Type", description: "Example Description", createdBy: "Ahmad Fahad", date: "", tourPrice: "Starts at 5 and ends at 8", TourstartandEndtime: "tourCategory", tourCategory: "tourActivities", groupORprivate: "groupORprivate", tourActivities: "tourActivities", tourImageURL: "waterwave"  ))
    }
}
