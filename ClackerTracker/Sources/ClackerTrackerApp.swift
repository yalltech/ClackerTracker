import SwiftUI
import SwiftData

@main
struct ClackerTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Keyboard.self, KeySwitch.self, Keycap.self, Build.self])
    }
}
