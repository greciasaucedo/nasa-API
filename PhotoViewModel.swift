//
//  PhotoViewModel.swift
//  newAPI
//
//  Created by Grecia Saucedo on 21/08/25.
//

import Foundation

@Observable
@MainActor
class PhotoViewModel: ObservableObject {
    var arrPhotos = [Photo]()
    
    func getPhotosNASA() async throws {
        
        // Objeto URL
        guard let url = URL(string: "https://api.nasa.gov/planetary/apod?api_key=DEMO_KEY&count=10") else {
            print ("Invalid URL")
            return
        }
        
        // Request a http con URL
        let urlRequest = URLRequest(url: url)
        
        //Realizar llamada con URL session
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            print("Error")
            return
        }
        
        // Decode la info de JSON
        let results = try JSONDecoder().decode([Photo].self, from: data)
        print(results)
        
        // Thread para actualizar la variable de Photos
        DispatchQueue.main.async {
            self.arrPhotos = results
        }
    }
}
