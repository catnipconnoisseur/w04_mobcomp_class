//
//  MovieStore.swift
//  W04_Tiffany
//
//  Created by student on 02/10/25.
//

import Foundation
import SwiftUI

struct GhibliFilm: Decodable {
    let id: String?
    let title: String?
    let description: String?
    let release_date: String?
    let image: String?
    let rt_score: String?
}

final class MovieStore: ObservableObject {
    @Published var movies: [Movie] = []
    @Published var favorites: Set<UUID> = []

    init() {
        self.movies = Self.sampleMovies()
        Task {
            await fetchGhibliFilms()
        }
    }

    func revealEasterEgg() {
        if !movies.contains(where: { $0.title == "On Your Mark" }) {
            let egg = Movie(
                title: "On Your Mark",
                genre: "Short Film",
                year: 1995,
                rating: 7.5,
                posterURL: URL(string: "https://i.imgur.com/f3zoChL.jpg"),
                overview: "A rare Ghibli short directed by Hayao Miyazaki, originally made for the rock duo Chage & Aska."
            )
            movies.insert(egg, at: movies.count)
        }
    }

    @MainActor
    func fetchGhibliFilms() async {
        guard let url = URL(string: "https://ghibliapi.vercel.app/films") else { return }
        do {
            let (data, response) = try await URLSession.shared.data(from: url, delegate: nil)
            if let http = response as? HTTPURLResponse, http.statusCode == 200 {
                let decoder = JSONDecoder()
                let films = try decoder.decode([GhibliFilm].self, from: data)
                let mapped: [Movie] = films.map { film in
                    let title = film.title ?? "Untitled"
                    let overview = film.description ?? ""
                    let year = Int(film.release_date ?? "") ?? 0
                    let rating = Double(film.rt_score ?? "") ?? 0.0
                    let posterURL = film.image.flatMap { URL(string: $0) }
                    return Movie(title: title, genre: "Ghibli", year: year, rating: rating, posterURL: posterURL, overview: overview)
                }
                if !mapped.isEmpty {
                    self.movies = mapped
                }
            }
        } catch {
            print("Failed to fetch Ghibli API films:", error)
        }
    }

    static func sampleMovies() -> [Movie] {
        return [
            Movie(title: "My Neighbor Totoro", genre: "Fantasy", year: 1988, rating: 8.2,
                  posterURL: URL(string: "https://image.tmdb.org/t/p/w500/rtGDOeG9LzoerkDGZF9dnVeLppL.jpg"),
                  overview: "Two sisters encounter friendly forest spirits in rural Japan."),
            Movie(title: "Spirited Away", genre: "Fantasy", year: 2001, rating: 8.6,
                  posterURL: URL(string: "https://image.tmdb.org/t/p/w500/oRvMaJOmapypFUcQqpgHMZA6qL9.jpg"),
                  overview: "A young girl becomes trapped in a mysterious bathhouse for spirits."),
            Movie(title: "Princess Mononoke", genre: "Fantasy", year: 1997, rating: 8.4,
                  posterURL: URL(string: "https://image.tmdb.org/t/p/w500/jHWmNrWCU2NVoJ8T3L8R9zT2bqz.jpg"),
                  overview: "A young warrior finds himself caught between forest gods and humans."),
            Movie(title: "Howl's Moving Castle", genre: "Fantasy", year: 2004, rating: 8.2,
                  posterURL: URL(string: "https://image.tmdb.org/t/p/w500/TkTPELv4kC3u1lkloush8skOjE.jpg"),
                  overview: "A cursed woman seeks help from a wizard and his magical castle."),
            Movie(title: "Kiki's Delivery Service", genre: "Fantasy", year: 1989, rating: 7.8,
                  posterURL: URL(string: "https://image.tmdb.org/t/p/w500/9pUxNTIwJqN7YrkFzj3oVn88j2D.jpg"),
                  overview: "A young witch starts her training by running an air delivery service."),
            Movie(title: "Ponyo", genre: "Fantasy", year: 2008, rating: 7.6,
                  posterURL: URL(string: "https://image.tmdb.org/t/p/w500/yp8vEZflGynlEylxEesbYasc06i.jpg"),
                  overview: "A goldfish princess yearns to become human after meeting a boy."),
            Movie(title: "The Wind Rises", genre: "Drama", year: 2013, rating: 7.8,
                  posterURL: URL(string: "https://image.tmdb.org/t/p/w500/jfwSexzlIzaOgxP9A8bTA6t8YYb.jpg"),
                  overview: "A biopic of Jiro Horikoshi, designer of fighter planes in WWII."),
            Movie(title: "Castle in the Sky", genre: "Adventure", year: 1986, rating: 8.0,
                  posterURL: URL(string: "https://image.tmdb.org/t/p/w500/npOnzAbLh6VOIu3naU5QaEcTepo.jpg"),
                  overview: "Two young orphans search for a legendary floating island."),
            Movie(title: "The Tale of the Princess Kaguya", genre: "Drama", year: 2013, rating: 8.0,
                  posterURL: URL(string: "https://image.tmdb.org/t/p/w500/vik8Ywv3PW6VOQbEqkUKB3QWJ5K.jpg"),
                  overview: "A magical princess is discovered inside a bamboo stalk."),
            Movie(title: "Nausicaä of the Valley of the Wind", genre: "Sci-Fi", year: 1984, rating: 8.0,
                  posterURL: URL(string: "https://image.tmdb.org/t/p/w500/qhR4lkfy7NJ6q9M2s2Y2g4tRCOk.jpg"),
                  overview: "A princess navigates a toxic wasteland and giant insects in a post-apocalyptic world.")
        ]
    }
}
