import SwiftUI

struct KeycapDetailView: View {
    let keycap: Keycap
    @State private var showingEdit = false

    var body: some View {
        List {
            Section("Identity") {
                LabeledContent("Name",         value: keycap.name)
                LabeledContent("Manufacturer", value: keycap.manufacturer)
                LabeledContent("Profile",      value: keycap.profile)
                LabeledContent("Colorway",     value: keycap.colorway)
            }
            Section("Material") {
                LabeledContent("Material", value: keycap.material)
                LabeledContent("Legends",  value: keycap.legends)
            }
            if !keycap.notes.isEmpty {
                Section("Notes") {
                    Text(keycap.notes).foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle(keycap.name.isEmpty ? "Keycaps" : keycap.name)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Edit") { showingEdit = true }
            }
        }
        .sheet(isPresented: $showingEdit) {
            KeycapFormView(keycap: keycap)
        }
    }
}
