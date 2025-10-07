/*
See the LICENSE.txt file for this sample’s licensing information.

Abstract:
A view showing featured landmarks above a list of all of the landmarks.
*/
import SwiftUI

struct ContentView: View {
    @State private var selection: Tab = .moodiePicks

    enum Tab {
        case moodiePicks
        case allPlaylists
    }

    var body: some View {
        TabView(selection: $selection) {
            MoodieHome()
                .tabItem {
                    Label("Moodie Picks", systemImage: "music.note.list")
                }
                .tag(Tab.moodiePicks)

            PlaylistList()
                .tabItem {
                    Label("All Playlists", systemImage: "square.stack")
                }
                .tag(Tab.allPlaylists)
        }
    }
}

#Preview {
    ContentView()
        .environment(ModelData())
}
