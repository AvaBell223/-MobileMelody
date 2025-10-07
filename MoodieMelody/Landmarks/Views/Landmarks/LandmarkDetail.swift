
import SwiftUI

struct PlaylistDetail: View {
    @Environment(ModelData.self) var modelData
    var playlist: Playlist

    var playlistIndex: Int {
        modelData.playlists.firstIndex(where: { $0.id == playlist.id })!
    }

    var body: some View {
        @Bindable var modelData = modelData

        ScrollView {
            CircleImage(image: playlist.image)
                .frame(height: 300)
                .offset(y: -130)
                .padding(.bottom, -130)

            VStack(alignment: .leading) {
                HStack {
                    Text(playlist.name)
                        .font(.title)
                    FavoriteButton(isSet: $modelData.playlists[playlistIndex].isFavorite)
                }

                HStack {
                    Text("Mood: \(playlist.mood.rawValue)")
                    Spacer()
                    Text("By: \(playlist.creator)")
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)

                Divider()

                Text("About This Playlist")
                    .font(.title2)
                Text(playlist.description)
            }
            .padding()
        }
        .navigationTitle(playlist.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    let modelData = ModelData()
    return PlaylistDetail(playlist: modelData.playlists[0])
        .environment(modelData)
}
