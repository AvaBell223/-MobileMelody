

import SwiftUI

struct MoodieHome: View {
    @Environment(ModelData.self) var modelData
    @State private var showingProfile = false

    var body: some View {
        NavigationSplitView {
            List {
                // Featured mood playlists
                PageView(pages: modelData.features.map { FeatureCard(landmark: $0) })
                    .listRowInsets(EdgeInsets())
                
                // Display mood categories (Happy, Sad, Chill, etc.)
                ForEach(modelData.categories.keys.sorted(), id: \.self) { mood in
                    CategoryRow(categoryName: mood, items: modelData.categories[mood]!)
                }
                .listRowInsets(EdgeInsets())
            }
            .listStyle(.inset)
            .navigationTitle("Moodie Picks")
            .toolbar {
                Button {
                    showingProfile.toggle()
                } label: {
                    Label("Your Profile", systemImage: "person.crop.circle")
                }
            }
            .sheet(isPresented: $showingProfile) {
                ProfileHost()
                    .environment(modelData)
            }
        } detail: {
            Text("Choose a Playlist")
        }
    }
}

#Preview {
    MoodieHome()
        .environment(ModelData())
}
