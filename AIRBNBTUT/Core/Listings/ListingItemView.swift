//
//  ListingItemView.swift
//  AIRBNBTUT
//
//  Created by ATTOUNGBRE Hallya on 03/10/2025.
//

import SwiftUI

struct ListingItemView: View {
    var images = [
        "image1",
        "image2",
        "image3",
        "image4",
    ]
    var body: some View {
        VStack(spacing: 8){
            //images
            TabView {
                ForEach(images, id: \.self){ image in
                    Image(image)
                        .resizable()
                        .scaledToFill()
                }
            }
            .frame(height: 320)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .tabViewStyle(.page)
            
            //listing details
                        
            HStack(alignment: .top){
                //details
                VStack(alignment: .leading){
                    
                    Text("Créteil, Val de Marne")
                        .fontWeight(.semibold)
                    Text("10 km de chez vous")
                    Text("5 Nov - 5 Dec ")
                    HStack(spacing: 4){
                        Text("567€")
                            .fontWeight(.semibold)
                        Text("par nuit")
                    }
                }
                Spacer()
                // ratings
                HStack{
                    Image(systemName: "star.fill")
                    
                    Text("4.7")
                    
                }
            }
            .font(.footnote)
            
        }
        .padding()
    }
}

#Preview {
    ListingItemView()
}
