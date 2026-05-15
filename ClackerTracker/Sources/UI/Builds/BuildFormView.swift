import SwiftUI
import SwiftData

struct BuildFormView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    var build: Build?

    @Query(sort: \Keyboard.name)  private var keyboards: [Keyboard]
    @Query(sort: \KeySwitch.name) private var switches:  [KeySwitch]
    @Query(sort: \Keycap.name)    private var keycaps:   [Keycap]

    @State private var name:       String    = ""
    @State private var foams:      String    = ""
    @State private var mods:       String    = ""
    @State private var notes:      String    = ""
    @State private var selectedKeyboard: Keyboard?
    @State private var selectedSwitch:   KeySwitch?
    @State private var selectedKeycap:   Keycap?

    private var isEditing: Bool { build != nil }

    var body: some View {
        NavigationStack {
            Form {
                Section("Name") {
                    TextField("Build Name", text: $name)
                }
                Section("Components") {
                    Picker("Keyboard", selection: $selectedKeyboard) {
                        Text("None").tag(Optional<Keyboard>.none)
                        ForEach(keyboards) { kb in
                            Text(kb.name).tag(Optional(kb))
                        }
                    }
                    Picker("Switches", selection: $selectedSwitch) {
                        Text("None").tag(Optional<KeySwitch>.none)
                        ForEach(switches) { ks in
                            Text(ks.name).tag(Optional(ks))
                        }
                    }
                    Picker("Keycaps", selection: $selectedKeycap) {
                        Text("None").tag(Optional<Keycap>.none)
                        ForEach(keycaps) { kc in
                            Text(kc.name).tag(Optional(kc))
                        }
                    }
                }
                Section("Mods") {
                    TextField("Foam / Dampening", text: $foams)
                    TextField("Other Mods", text: $mods)
                }
                Section("Notes") {
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(4...)
                }
            }
            .navigationTitle(isEditing ? "Edit Build" : "New Build")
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
        guard let b = build else { return }
        name             = b.name
        foams            = b.foams
        mods             = b.mods
        notes            = b.notes
        selectedKeyboard = b.keyboard
        selectedSwitch   = b.switches
        selectedKeycap   = b.keycaps
    }

    private func save() {
        let b = build ?? Build()
        b.name     = name
        b.foams    = foams
        b.mods     = mods
        b.notes    = notes
        b.keyboard = selectedKeyboard
        b.switches = selectedSwitch
        b.keycaps  = selectedKeycap
        if build == nil { modelContext.insert(b) }
        try? modelContext.save()
        dismiss()
    }
}
