//
//  File.swift
//  MoodieMelody
//
//  Created by admin on 4/8/25.
//

import SwiftUI
import CoreLocation

struct Playlist: Identifiable, Decodable {
    var id: Int
    var name: String
    var image: String // Assuming this is a string representing the image asset name
    var isFavorite: Bool
    var description: String
    var genre: String
    var locationCoordinate: CLLocationCoordinate2D

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case image
        case isFavorite
        case description
        case genre
        case locationCoordinate = "location" // Make sure this matches your JSON key for the coordinate
    }

    // Custom initializer to decode CLLocationCoordinate2D
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        id = try container.decode(Int.self, forKey: .id)
        name = try container.decode(String.self, forKey: .name)
        image = try container.decode(String.self, forKey: .image)
        isFavorite = try container.decode(Bool.self, forKey: .isFavorite)
        description = try container.decode(String.self, forKey: .description)
        genre = try container.decode(String.self, forKey: .genre)
        
        // Decode the location as a dictionary containing latitude and longitude
        let location = try container.decode([String: Double].self, forKey: .locationCoordinate)
        let latitude = location["latitude"] ?? 0.0
        let longitude = location["longitude"] ?? 0.0
        locationCoordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
