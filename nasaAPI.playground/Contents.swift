import SwiftUI

var arrPhotos = [Photo]()

struct Photo : Identifiable, Codable, Hashable {
    var id = UUID()
    var title : String
    var explanation : String
    var url : String?
    
    enum CodingKeys : String, CodingKey {
        case title
        case explanation
        case url
    }
}

func getPhotosNASA() async throws -> [Photo] {
    
    let url = URL(string: "https://api.nasa.gov/planetary/apod?api_key=DEMO_KEY&count=10")
    let (data,_) = try await URLSession.shared.data(from: url!)
    let places = try JSONDecoder().decode([Photo].self, from: data)
            
    return places
}

Task {
    arrPhotos = try await getPhotosNASA()
    
    arrPhotos.forEach { item in
        print(item.explanation)
    }
}
    
