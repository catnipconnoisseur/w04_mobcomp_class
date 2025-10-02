//
//  MovieCardView.swift
//  W04_Tiffany
//
//  Created by student on 02/10/25.
//

import SwiftUI

struct MovieCardView: View {
    let movie: Movie
    @Binding var isFavorite: Bool
    var namespace: Namespace.ID

    @State private var pressed = false

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Group {
                if let url = movie.posterURL {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .background(Color.black.opacity(0.2))
                        case .success(let image):
                            image.resizable()
                                 .aspectRatio(2/3, contentMode: .fill)
                                 .clipped()
                        case .failure:
                            Image("placeholder")
                                .resizable()
                                .aspectRatio(2/3, contentMode: .fill)
                                .clipped()
                        @unknown default:
                            Color.gray.opacity(0.2)
                        }
                    }
                } else {
                    Color.gray.opacity(0.2)
                }
            }
            .matchedGeometryEffect(id: movie.id, in: namespace)

            LinearGradient(
                gradient: Gradient(colors: [Color.clear, Color.black.opacity(0.8)]),
                startPoint: .center, endPoint: .bottom
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .cornerRadius(14)

            VStack(alignment: .leading, spacing: 6) {
                Text(movie.title)
                    .font(.headline)
                    .foregroundColor(.white)
                    .lineLimit(1)

                HStack(spacing: 8) {
                    Text(movie.genre)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                        .lineLimit(1)
                    Spacer()
                    Label(String(format: "%.1f", movie.rating), systemImage: "star.fill")
                        .font(.caption2)
                        .foregroundColor(.yellow)
                }
            }
            .padding(10)

            VStack {
                HStack {
                    Spacer()
                    Button {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            isFavorite.toggle()
                        }
                    } label: {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .padding(8)
                            .background(.ultraThinMaterial)
                            .clipShape(Circle())
                            .foregroundColor(isFavorite ? .ucflixRed : .white)
                    }
                }
                Spacer()
            }
            .padding(10)
        }
        .frame(height: 260)
        .background(Color.black)
        .cornerRadius(14)
        .shadow(color: Color.black.opacity(0.6), radius: 8, x: 0, y: 6)
        .scaleEffect(pressed ? 0.98 : 1.0)
        .onLongPressGesture(minimumDuration: 0.08, pressing: { p in
            withAnimation(.easeInOut(duration: 0.12)) { pressed = p }
        }, perform: {})
    }
}
