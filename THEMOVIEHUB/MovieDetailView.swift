//
//  MovieDetailView.swift
//  THEMOVIEHUB
//
//  Created by Abhishek Singh Chouhan on 20/08/25.
//

import SwiftUI
import SwiftData
struct MovieDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var favourites:[FavouriteMovie]
    @State var selectedmovie:OMDbMovie?
    @State var click=false
    //  @State var omdb:[OMDbSearchMovie]?
    @State var imdbID: String?
    var body: some View {
        NavigationStack{
            List{    VStack(spacing:20) {
                VStack(spacing: 15) {
                    
                    AsyncImage(url:URL(string:selectedmovie?.Poster ?? "nil")){ image in
                        image.resizable()
                            .scaledToFit()
                            .frame(height:400)
                            .cornerRadius(12)
                            .shadow(radius: 8)
                    }placeholder:{
                        ProgressView()
                    }
                    Text(selectedmovie?.Title ?? "No Title Available")
                        .font(.title)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    HStack {
                        Text(selectedmovie?.Year ?? "N/A")
                        Text("•")
                        Text(selectedmovie?.Runtime ?? "N/A")
                        Text("•")
                        Text(selectedmovie?.Rated ?? "N/A")
                    }
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                }
                
                .padding(.horizontal)
                if let rating = selectedmovie?.imdbRating, rating != "N/A" {
                    HStack(spacing: 8) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text("IMDb Rating: \(rating)/10")
                            .font(.headline)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(.vertical, 8)
                    .padding(.horizontal, 16)
                    .background(Color.yellow.opacity(0.2))
                    .cornerRadius(20)
                }
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("Plot Summary")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(selectedmovie?.Plot ?? "No plot available")
                        .font(.body)
                        .lineSpacing(4)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.horizontal)
                .padding(.vertical, 8)
                
                // Cast Section
                if let actors = selectedmovie?.Actors, actors != "N/A" {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Cast")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text(actors)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                }
                if let awards = selectedmovie?.Awards, awards != "N/A" {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Awards")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text(awards)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                }
                
                Spacer()
            }
            .padding(.vertical)
            }
            .toolbar{
                Button{
                    //click.toggle()
                    toggleFavourite()
                }label:{
                    Image(systemName:isFavourite ? "heart.fill":"heart")
                }
            }
            .navigationTitle("Description")
            .navigationBarTitleDisplayMode(.inline)
            .background(Color(.systemGroupedBackground))
        }

            .task{
                 do{
                    selectedmovie=try await detailedapi(id:imdbID ?? "nil")
                }catch{
                    print("error:: ",error)
                }
            }
    }
       
    func detailedapi(id:String)async throws->OMDbMovie{
             guard let url=URL(string:"https://www.omdbapi.com/?i=\(id)&apikey=2eb1107")else{
                throw URLError(.badURL)
            }
            let (data, _) = try await URLSession.shared.data(from:url)
            let decoder=try JSONDecoder().decode(OMDbMovie.self,from: data)
            return decoder
        }
    var isFavourite: Bool {
           guard let movie = selectedmovie else { return false }
           return favourites.contains { $0.imdbID == movie.imdbID }
       }
    private func toggleFavourite() {
        guard let movie = selectedmovie else { return }
        
        if let existing = favourites.first(where: { $0.imdbID == movie.imdbID }) {
            modelContext.delete(existing) // remove favourite
        } else {
            let fav = FavouriteMovie(
                imdbID: movie.imdbID,
                title: movie.Title,
                year: movie.Year,
                poster: movie.Poster
            )
            modelContext.insert(fav) // add favourite
        }
    }
}

#Preview {
    MovieDetailView()
        .modelContainer(for: FavouriteMovie.self, inMemory: true)
}
 

//
//let Title: String
//let Year: String
//let Rated: String
//let Released: String
//let Runtime: String
//let Genre: String
//let Director: String
//let Writer: String
//let Actors: String
//let Plot: String
//let Language: String
//let Awards: String
//let Poster: String
//let imdbRating: String
//let imdbID: String
