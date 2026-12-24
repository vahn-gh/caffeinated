import AppKit
import SwiftUI

@main
struct CaffeinatedApp: App {
    var body: some Scene {
        MenuBarExtra("Caffeinated", systemImage: "cup.and.saucer") {
            VStack(alignment: .leading, spacing: 12) {
                Text("Caffeinated")
                    .font(.headline)
                Text("Inactive")
                    .foregroundStyle(.secondary)
                Divider()
                Button("Quit") {
                    NSApplication.shared.terminate(nil)
                }
            }
            .padding()
            .frame(width: 220, alignment: .leading)
        }
        .menuBarExtraStyle(.window)
    }
}
