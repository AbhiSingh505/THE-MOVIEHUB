//
//  FavouritesView.swift
//  THEMOVIEHUB
//
//  Created by Abhishek Singh Chouhan on 20/08/25.
//

import SwiftUI
import SwiftData
struct FavouritesView: View {
    @Query private var favourites:[FavouriteMovie]
    var body: some View {
        List(favourites){ fav in
            HStack {
                AsyncImage(url: URL(string: fav.poster)) { image in
                    image.resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 90)
                        .cornerRadius(8)
                } placeholder: {
                    Color.gray.frame(width: 60, height: 90)
                }
            
                VStack(alignment: .leading) {
                    Text(fav.title)
                        .font(.headline)
                    Text(fav.year)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
        }
        .navigationTitle("Favourites")
    }
}


#Preview {
    FavouritesView()
}
