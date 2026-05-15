import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            KeyboardsView()
                .tabItem { Label("Keyboards", systemImage: "keyboard") }

            SwitchesView()
                .tabItem { Label("Switches", systemImage: "switch.2") }

            KeycapsView()
                .tabItem { Label("Keycaps", systemImage: "square.grid.3x3") }

            BuildsView()
                .tabItem { Label("Builds", systemImage: "wrench.and.screwdriver") }
        }
    }
}
