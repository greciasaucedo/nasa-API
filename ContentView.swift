//
//  ContentView.swift
//  newAPI
//
//  Created by Grecia Saucedo on 21/08/25.
//

import SwiftUI

// Detail View
struct PhotoDetailView: View {
    let photo: Photo
    
    var body: some View {
        ScrollView {
            VStack {
                if let urlString = photo.url, let url = URL(string: urlString) {
                    AsyncImage(url: url) { image in
                        image.resizable()
                            .scaledToFit()
                            .cornerRadius(16)
                            .padding()
                    } placeholder: {
                        ProgressView()
                            .padding()
                    }
                }
                
                Text(photo.title)
                    .font(.title2)
                    .bold()
                    .padding(.top)
                
                Text(photo.explanation)
                    .font(.body)
                    .padding()
                
                Spacer()
            }
        }
        .navigationTitle(photo.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// Row View (Card Style)
struct PhotoRowView: View {
    let photo: Photo
    
    var body: some View {
        HStack {
            if let urlString = photo.url, let url = URL(string: urlString) {
                AsyncImage(url: url) { image in
                    image.resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                } placeholder: {
                    Color.gray.opacity(0.3)
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(photo.title)
                    .font(.headline)
                    .bold()
                
                Text(photo.explanation)
                    .font(.caption)
                    .lineLimit(2)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(UIColor.systemGray6))
        .cornerRadius(16)
        .shadow(radius: 2)
        .padding(.horizontal)
    }
}

// Content View
struct ContentView: View {
    @StateObject private var photoVM = PhotoViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("NASA Photos 🚀")
                    .font(.largeTitle)
                    .bold()
                    .padding(.leading)
                
                ScrollView {
                    LazyVStack(spacing: 20) {
                        ForEach(photoVM.arrPhotos) { photo in
                            NavigationLink(destination: PhotoDetailView(photo: photo)) {
                                PhotoRowView(photo: photo)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                }
            }
            .padding(.top)
            .task { // 👈 fetches photos when view appears
                do {
                    try await photoVM.getPhotosNASA()
                } catch {
                    print("Error fetching photos: \(error)")
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
