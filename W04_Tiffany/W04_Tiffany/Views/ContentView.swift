//
//  ContentView.swift
//  W04_Tiffany
//
//  Created by student on 02/10/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: MovieStore
    @State private var searchText: String = ""
    @State private var navigationPath = NavigationPath()
    @Namespace private var cardNamespace
    @State private var selectedFilter: String = "All"
    let filters = ["All", "Latest", "Top Rated", "Favorites"]

    var filtered: [Movie] {
        var base = store.movies
        switch selectedFilter {
        case "Favorites":
            base = base.filter { store.favorites.contains($0.id) }
        case "Latest":
            base = base.sorted(by: { $0.year > $1.year }).prefix(5).map { $0 }
        case "Top Rated":
            base = base.sorted(by: { $0.rating > $1.rating }).prefix(5).map { $0 }
        default:
            break
        }
        if !searchText.isEmpty {
            base = base.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.genre.localizedCaseInsensitiveContains(searchText)
            }
        }
        return Array(base)
    }

    var body: some View {
        NavigationStack(path: $navigationPath) {
            VStack(spacing: 12) {
                Text("UCFlix")
                    .font(.custom("HelveticaNeue-Bold", size: 32))
                    .foregroundColor(.ucflixRed)
                    .padding(.top, 16)

                TextField("Search movies...", text: $searchText)
                    .padding(10)
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(8)
                    .padding(.horizontal)

                Picker("Filter", selection: $selectedFilter) {
                    ForEach(filters, id: \.self) { filter in
                        Text(filter).tag(filter)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)

                ScrollView {
                    VStack(spacing: 20) {
                        TabView {
                            ForEach(store.movies.prefix(5)) { movie in
                                if let url = movie.posterURL {
                                    AsyncImage(url: url) { phase in
                                        switch phase {
                                        case .success(let image):
                                            image.resizable()
                                                 .scaledToFit()
                                                 .frame(height: 360)
                                                 .cornerRadius(16)
                                                 .shadow(radius: 6)
                                                 .padding(.horizontal, 24)
                                        default:
                                            Color.gray.frame(height: 360)
                                                .cornerRadius(16)
                                                .padding(.horizontal, 24)
                                        }
                                    }
                                    .background(Color.black)
                                }
                            }
                        }
                        .tabViewStyle(PageTabViewStyle())
                        .frame(height: 380)

                        LazyVGrid(columns: [GridItem(.adaptive(minimum: 160), spacing: 16)], spacing: 16) {
                            ForEach(filtered) { movie in
                                let favBinding = Binding<Bool>(
                                    get: { store.favorites.contains(movie.id) },
                                    set: { newVal in
                                        if newVal { store.favorites.insert(movie.id) }
                                        else { store.favorites.remove(movie.id) }
                                    }
                                )
                                NavigationLink(value: movie) {
                                    MovieCardView(movie: movie, isFavorite: favBinding, namespace: cardNamespace)
                                        .frame(height: 260)
                                        .contentShape(Rectangle())
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 16)

                        Button("the end?") {
                            store.revealEasterEgg()
                            if let egg = store.movies.first(where: { $0.title == "On Your Mark" }) {
                                navigationPath.append(egg)
                            }
                        }
                        .foregroundColor(.ucflixRed)
                        .padding(.vertical, 24)
                    }
                }
                .background(Color.black)
            }
            .navigationDestination(for: Movie.self) { movie in
                MovieDetailView(movie: movie, namespace: cardNamespace)
                    .environmentObject(store)
            }
            .preferredColorScheme(.dark)
        }
    }
}

extension Color {
    static let ucflixRed = Color(red: 229/255, green: 9/255, blue: 20/255)
}
