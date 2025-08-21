//
//  FavouriteMovie.swift
//  THEMOVIEHUB
//
//  Created by Abhishek Singh Chouhan on 21/08/25.
//

import SwiftData
@Model
class FavouriteMovie{
    var imdbID: String
        var title: String
        var year: String
        var poster: String

        init(imdbID: String, title: String, year: String, poster: String) {
            self.imdbID = imdbID
            self.title = title
            self.year = year
            self.poster = poster
        }
}
