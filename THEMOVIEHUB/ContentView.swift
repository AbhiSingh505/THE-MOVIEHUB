//
//  ContentView.swift
//  THEMOVIEHUB
//
//  Created by Abhishek Singh Chouhan on 20/08/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    //   @Environment(\.modelContext) private var modelContext
    //   @Query private var items: [Item]
    @State var omdb:[OMDbSearchMovie]=[]
  //  @State var selectedmovie:OMDbMovie?
    @State var selectedmovie:OMDbMovie?
    @State var query=""
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.orange, .pink],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            NavigationStack{
                // VStack{
                HStack(spacing:10){
                    TextField("search",text: $query)
                        .textFieldStyle(.roundedBorder)
                        .onSubmit { runSearch() }
                        .padding(.horizontal)
                    //  Text(omdb?.Actors ?? "nil")
                    
                    Button(action: runSearch) {
                        Label("Search", systemImage: "magnifyingglass")
                    }
                    .buttonStyle(.borderedProminent)
                } //hstack spacing:10 closure
                .padding()
                
                List(omdb, id: \.imdbID) { movie in
                    VStack(alignment: .leading) {
                        HStack{
                            AsyncImage(url:URL(string:movie.Poster)){ image in
                                image.resizable()
                                    .scaledToFit()
                                    .frame(width: 60, height: 90)
                                    .clipped()
                                    .overlay(
                                        LinearGradient(
                                            colors: [.black.opacity(0.6), .clear],
                                            startPoint: .bottom,
                                            endPoint: .top
                                        )
                                    )
                                
                                    .cornerRadius(8)
                            }placeholder: {
                                ProgressView()
                            }
                            
                            Text(movie.Title)
                                .font(.headline)
                                .foregroundColor(.primary)
                            
                        }
                        Text(movie.Year)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                         NavigationLink{
                             MovieDetailView(imdbID:movie.imdbID)
                        }label:{
                            Text("Description")
                        }
                    }
                    
                }
                //list closure
               
                .listStyle(.sidebar)
                .background(Color.clear)
                .toolbar{
                    NavigationLink{
                       FavouritesView()
                    }label:{
                        Text("Favourites")
                    }
                }
                .navigationTitle("THE MOVIE VERSE")
            }
            
        }
        
    }
    
  
    func runSearch() {
        Task {
            do {
                omdb = try await SearchMovie(query: query)
            } catch {
                print("error loading data:", error)
            }
        }
    }
  
    
    func SearchMovie(query:String) async throws->[OMDbSearchMovie]{
        guard  let url=URL(string:"https://www.omdbapi.com/?s=\(query)&apikey=2eb1107") else{
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoder=try JSONDecoder().decode(OMDbSearchResponse.self,from:data)
        return decoder.Search
    }
}

#Preview {
    ContentView()
        .modelContainer(for: FavouriteMovie.self, inMemory: true)
}
