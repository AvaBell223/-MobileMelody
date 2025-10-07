

import SwiftUI

struct PlaylistList: View {
    @Environment(ModelData.self) var modelData
    @State private var showFavoritesOnly = false

    var filteredPlaylists: [Playlist] {
        modelData.playlists.filter { playlist in
            (!showFavoritesOnly || playlist.isFavorite)
        }
    }

    var body: some View {
        NavigationSplitView {
            List {
                Toggle(isOn: $showFavoritesOnly) {
                    Text("Favorites Only")
                }

                ForEach(filteredPlaylists) { playlist in
                    NavigationLink {
                        PlaylistDetail(playlist: playlist)
                    } label: {
                        PlaylistRow(playlist: playlist)
                    }
                }
            }
            .animation(.default, value: filteredPlaylists)
            .navigationTitle("Playlists")
        } detail: {
            Text("Select a Playlist")
        }
    }
}

#Preview {
    PlaylistList()
        .environment(ModelData())
}
