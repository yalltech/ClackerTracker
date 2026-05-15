import SwiftUI
import SwiftData

struct KeycapFormView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    var keycap: Keycap?

    @State private var name:         String = ""
    @State private var manufacturer: String = ""
    @State private var profile:      String = ""
    @State private var colorway:     String = ""
    @State private var material:     String = ""
    @State private var legends:      String = ""
    @State private var notes:        String = ""

    private let profiles  = ["Cherry", "SA", "MT3", "OEM", "DSA", "KAT", "XDA", "MDA"]
    private let materials = ["ABS", "PBT"]
    private let legendTypes = ["Doubleshot", "Dye-sublimated", "Laser Engraved", "Pad Printed"]
    private var isEditing: Bool { keycap != nil }

    var body: some View {
        NavigationStack {
            Form {
                Section("Identity") {
                    TextField("Name", text: $name)
                    TextField("Manufacturer", text: $manufacturer)
                    TextField("Colorway", text: $colorway)
                }
                Section("Details") {
                    Picker("Profile", selection: $profile) {
                        Text("Select…").tag("")
                        ForEach(profiles, id: \.self) { Text($0).tag($0) }
                    }
                    Picker("Material", selection: $material) {
                        Text("Select…").tag("")
                        ForEach(materials, id: \.self) { Text($0).tag($0) }
                    }
                    Picker("Legends", selection: $legends) {
                        Text("Select…").tag("")
                        ForEach(legendTypes, id: \.self) { Text($0).tag($0) }
                    }
                }
                Section("Notes") {
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(4...)
                }
            }
            .navigationTitle(isEditing ? "Edit Keycaps" : "New Keycaps")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }.disabled(name.isEmpty)
                }
            }
            .onAppear { populate() }
        }
    }

    private func populate() {
        guard let kc = keycap else { return }
        name         = kc.name
        manufacturer = kc.manufacturer
        profile      = kc.profile
        colorway     = kc.colorway
        material     = kc.material
        legends      = kc.legends
        notes        = kc.notes
    }

    private func save() {
        let kc = keycap ?? Keycap()
        kc.name         = name
        kc.manufacturer = manufacturer
        kc.profile      = profile
        kc.colorway     = colorway
        kc.material     = material
        kc.legends      = legends
        kc.notes        = notes
        if keycap == nil { modelContext.insert(kc) }
        try? modelContext.save()
        dismiss()
    }
}
