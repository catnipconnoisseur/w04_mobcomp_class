//
//  Movie.swift
//  W04_Tiffany
//
//  Created by student on 02/10/25.
//

import Foundation

struct Movie: Identifiable, Codable, Hashable {
    let id: UUID
    let title: String
    let genre: String
    let year: Int
    let rating: Double
    let posterURL: URL?
    let overview: String

    init(id: UUID = UUID(), title: String, genre: String, year: Int, rating: Double, posterURL: URL?, overview: String) {
        self.id = id
        self.title = title
        self.genre = genre
        self.year = year
        self.rating = rating
        self.posterURL = posterURL
        self.overview = overview
    }
}
