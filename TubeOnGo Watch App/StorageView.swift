import SwiftUI

struct StorageView: View {
    @State private var usedStorage = "120 MB"
    @State private var freeStorage = "380 MB"

    var body: some View {
        VStack {
            Text("Storage Usage")
                .font(.headline)
            
            Text("Used: \(usedStorage)")
                .foregroundColor(.red)
            
            Text("Free: \(freeStorage)")
                .foregroundColor(.green)
            
            Button("Manage Downloads") {
                // TODO: Implement storage management
            }
            .buttonStyle(BorderedButtonStyle())
        }
    }
}
