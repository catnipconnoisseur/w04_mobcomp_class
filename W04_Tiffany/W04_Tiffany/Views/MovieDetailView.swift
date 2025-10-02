//
//  MovieDetailView.swift
//  W04_Tiffany
//
//  Created by student on 02/10/25.
//

import SwiftUI

struct MovieDetailView: View {
    let movie: Movie
    var namespace: Namespace.ID
    @EnvironmentObject var store: MovieStore
    @State private var showFullOverview = false

    var body: some View {
        GeometryReader { geo in
            ScrollView {
                ZStack(alignment: .bottom) {
                    if let url = movie.posterURL {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .success(let image):
                                image.resizable()
                                    .scaledToFill()
                                    .frame(width: geo.size.width, height: geo.size.height * 0.6)
                                    .clipped()
                            default:
                                Color.black.frame(height: geo.size.height * 0.6)
                            }
                        }
                    }

                    LinearGradient(
                        gradient: Gradient(colors: [Color.clear, Color.black.opacity(0.95)]),
                        startPoint: .center,
                        endPoint: .bottom
                    )
                    .frame(height: geo.size.height * 0.6)
                }

                VStack(alignment: .leading, spacing: 16) {
                    Text(movie.title)
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.white)

                    Text("\(movie.genre) • \(movie.year)")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.85))

                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text(String(format: "%.1f", movie.rating))
                            .foregroundColor(.yellow)
                    }
                    .font(.headline)

                    Text(movie.overview)
                        .font(.body)
                        .foregroundColor(.white)
                        .lineLimit(showFullOverview ? nil : 4)

                    Button(action: { withAnimation { showFullOverview.toggle() } }) {
                        Text(showFullOverview ? "Show less" : "Read more")
                            .font(.caption)
                            .foregroundColor(.ucflixRed)
                    }

                    Divider().background(Color.white.opacity(0.5))

                    Text("About Movie")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.ucflixRed)

                    Text(movie.overview)
                        .foregroundColor(.white)

                    Divider().background(Color.white.opacity(0.5))

                    Text("Cast Info")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.ucflixRed)

                    Text("Directed by Hayao Miyazaki\nStudio: Studio Ghibli\nMusic by Joe Hisaishi")
                        .foregroundColor(.white)

                    Button {
                        if store.favorites.contains(movie.id) {
                            store.favorites.remove(movie.id)
                        } else {
                            store.favorites.insert(movie.id)
                        }
                    } label: {
                        Label(store.favorites.contains(movie.id) ? "Favorited" : "Add Favorite",
                              systemImage: store.favorites.contains(movie.id) ? "heart.fill" : "heart")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.ucflixRed)

                    Spacer(minLength: 60)
                }
                .padding(.horizontal)
                .background(Color.black)
            }
            .ignoresSafeArea(edges: .top)
        }
        .navigationBarTitleDisplayMode(.inline)
        .tint(.ucflixRed)
    }
}
