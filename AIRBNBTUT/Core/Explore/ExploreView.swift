//
//  ExploreView.swift
//  AIRBNBTUT
//
//  Created by ATTOUNGBRE Hallya on 03/10/2025.
//

import SwiftUI

struct ExploreView: View {
    var body: some View {
        NavigationStack{
            ScrollView{
                LazyVStack (spacing: 32){
                    ForEach(0 ... 10, id: \.self ) {
                        listing in ListingItemView()
                            .frame(height: 400)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }
        }
    }
}

#Preview {
    ExploreView()
}
