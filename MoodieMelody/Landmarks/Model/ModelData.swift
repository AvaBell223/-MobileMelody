
import Foundation

class ModelData: ObservableObject {
    @Published var playlists: [Playlist] = load("playlists.json")
}

func load<T: Decodable>(_ filename: String, as type: T.Type = T.self) -> T {
    let data: Data

    guard let file = Bundle.main.url(forResource: filename, withExtension: nil)
        else {
            fatalError("Couldn't find \(filename) in main bundle.")
    }

    do {
        data = try Data(contentsOf: file)
    } catch {
        fatalError("Couldn't load \(filename) from main bundle: \(error.localizedDescription)")
    }

    let decoder = JSONDecoder()
    
    do {
        let decodedData = try decoder.decode(T.self, from: data)
        return decodedData
    } catch {
        fatalError("Couldn't parse \(filename) as \(T.self): \(error.localizedDescription)")
    }
}
