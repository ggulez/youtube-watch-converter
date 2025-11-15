import SwiftUI

struct PlaylistView: View {
    let videos = [
        Video(id: "1", title: "First Video", thumbnail: "video1"),
        Video(id: "2", title: "Second Video", thumbnail: "video2"),
        Video(id: "3", title: "Third Video", thumbnail: "video3")
    ]
    
    var body: some View {
        List(videos) { video in
            NavigationLink(destination: VideoDetailView(video: video)) {
                HStack {
                    Image(video.thumbnail)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 40, height: 40) // Thumbnail size
                    Text(video.title)
                        .font(.footnote)
                        .lineLimit(1)
                }
            }
        }
        .navigationTitle("Tube on the Run")
    }
}

struct Video: Identifiable {
    let id: String
    let title: String
    let thumbnail: String
}
