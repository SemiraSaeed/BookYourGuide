//
//  TGProfile.swift
//  BookYourGuide
//
//  Created by Samira Omer on 10/06/2023.
//

import SwiftUI

struct TGProfile: View {
    @EnvironmentObject var tourGuide: TourGuideViewModel
    var body: some View {
        VStack{
            Text("Succesfully authenticated \(tourGuide.tourGuide?.firstName ?? "") \(tourGuide.tourGuide?.lastName ?? "")")
//            Text("\(tourGuide.tourGuide?.gender ?? "")")
            Button(action: {
                tourGuide.signOut()
                
            }){
                Text ("Sign Out")
            }
            
        }
    }
}

struct TGProfile_Previews: PreviewProvider {
    static var previews: some View {
        TGProfile()
    }
}
