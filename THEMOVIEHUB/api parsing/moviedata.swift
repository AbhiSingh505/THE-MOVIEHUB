//
//  apiparsing.swift
//  THEMOVIEHUB
//
//  Created by Abhishek Singh Chouhan on 20/08/25.
//

import Foundation
struct OMDbMovie: Codable,Identifiable{
    let Title: String
    let Year: String
    let Rated: String
    let Released: String
    let Runtime: String
    let Genre: String
    let Director: String
    let Writer: String
    let Actors: String
    let Plot: String
    let Language: String
    let Awards: String
    let Poster: String
    let imdbRating: String
    let imdbID: String
    // Required by Identifiable
      var id: String { imdbID }

}
