//
//  apiparsing.swift
//  THEMOVIEHUB
//
//  Created by Abhishek Singh Chouhan on 20/08/25.
//

import Foundation
struct OMDbSearchResponse: Codable {
    let Search: [OMDbSearchMovie]
}
struct OMDbSearchMovie: Codable, Identifiable {
    let Title: String
    let Year: String
    let imdbID: String
    let movieType: String
    let Poster: String

    var id: String { imdbID }

    enum CodingKeys: String, CodingKey {
        case Title
        case Year
        case imdbID
        case movieType = "Type"   // map JSON key "Type" → Swift property "movieType"
        case Poster
    }
}

struct OMDbMovie: Codable, Identifiable {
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

    var id: String { imdbID }
}

