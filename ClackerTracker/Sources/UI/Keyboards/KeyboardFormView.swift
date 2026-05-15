import SwiftUI
import SwiftData

struct KeyboardFormView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    var keyboard: Keyboard?

    @State private var name:         String = ""
    @State private var brand:        String = ""
    @State private var layout:       String = ""
    @State private var caseMaterial: String = ""
    @State private var caseColor:    String = ""
    @State private var plate:        String = ""
    @State private var pcb:          String = ""
    @State private var mountStyle:   String = ""
    @State private var notes:        String = ""

    private var isEditing: Bool { keyboard != nil }

    var body: some View {
        NavigationStack {
            Form {
                Section("Identity") {
                    TextField("Name", text: $name)
                    TextField("Brand", text: $brand)
                    TextField("Layout (65%, TKL, Full…)", text: $layout)
                }
                Section("Construction") {
                    TextField("Case Material (Aluminum, Polycarbonate…)", text: $caseMaterial)
                    TextField("Case Color", text: $caseColor)
                    TextField("Plate Material (Brass, Aluminum, FR4…)", text: $plate)
                    TextField("PCB", text: $pcb)
                    TextField("Mount Style (Top, Gasket, Tray…)", text: $mountStyle)
                }
                Section("Notes") {
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(4...)
                }
            }
            .navigationTitle(isEditing ? "Edit Keyboard" : "New Keyboard")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .disabled(name.isEmpty)
                }
            }
            .onAppear { populate() }
        }
    }

    private func populate() {
        guard let kb = keyboard else { return }
        name         = kb.name
        brand        = kb.brand
        layout       = kb.layout
        caseMaterial = kb.caseMaterial
        caseColor    = kb.caseColor
        plate        = kb.plate
        pcb          = kb.pcb
        mountStyle   = kb.mountStyle
        notes        = kb.notes
    }

    private func save() {
        let kb = keyboard ?? Keyboard()
        kb.name         = name
        kb.brand        = brand
        kb.layout       = layout
        kb.caseMaterial = caseMaterial
        kb.caseColor    = caseColor
        kb.plate        = plate
        kb.pcb          = pcb
        kb.mountStyle   = mountStyle
        kb.notes        = notes
        if keyboard == nil { modelContext.insert(kb) }
        try? modelContext.save()
        dismiss()
    }
}
