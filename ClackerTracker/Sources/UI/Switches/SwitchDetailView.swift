import SwiftUI

struct SwitchDetailView: View {
    let keySwitch: KeySwitch
    @State private var showingEdit = false

    var body: some View {
        List {
            Section("Identity") {
                LabeledContent("Name",  value: keySwitch.name)
                LabeledContent("Brand", value: keySwitch.brand)
                LabeledContent("Type",  value: keySwitch.type)
            }
            Section("Inventory") {
                LabeledContent("Quantity", value: "\(keySwitch.quantity)")
            }
            Section("Specs") {
                if keySwitch.actuation > 0 { LabeledContent("Actuation", value: "\(keySwitch.actuation, specifier: "%.0f")g") }
                if keySwitch.bottomOut > 0 { LabeledContent("Bottom Out", value: "\(keySwitch.bottomOut, specifier: "%.0f")g") }
                if keySwitch.travel > 0    { LabeledContent("Travel",     value: "\(keySwitch.travel, specifier: "%.1f")mm") }
            }
            Section("Modding") {
                LabeledContent("Lubed",    value: keySwitch.lubed ? "Yes" : "No")
                if !keySwitch.lubricant.isEmpty { LabeledContent("Lubricant", value: keySwitch.lubricant) }
                if !keySwitch.springs.isEmpty   { LabeledContent("Springs",   value: keySwitch.springs) }
            }
            if !keySwitch.notes.isEmpty {
                Section("Notes") {
                    Text(keySwitch.notes).foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle(keySwitch.name.isEmpty ? "Switch" : keySwitch.name)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Edit") { showingEdit = true }
            }
        }
        .sheet(isPresented: $showingEdit) {
            SwitchFormView(keySwitch: keySwitch)
        }
    }
}
