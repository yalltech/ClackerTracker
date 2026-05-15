import SwiftUI
import SwiftData

struct SwitchFormView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    var keySwitch: KeySwitch?

    @State private var name:      String = ""
    @State private var brand:     String = ""
    @State private var type:      String = ""
    @State private var quantity:  Int    = 0
    @State private var lubed:     Bool   = false
    @State private var lubricant: String = ""
    @State private var springs:   String = ""
    @State private var actuation: String = ""
    @State private var bottomOut: String = ""
    @State private var travel:    String = ""
    @State private var notes:     String = ""

    private let switchTypes = ["Linear", "Tactile", "Clicky", "Silent Linear", "Silent Tactile"]
    private var isEditing: Bool { keySwitch != nil }

    var body: some View {
        NavigationStack {
            Form {
                Section("Identity") {
                    TextField("Name", text: $name)
                    TextField("Brand", text: $brand)
                    Picker("Type", selection: $type) {
                        Text("Select…").tag("")
                        ForEach(switchTypes, id: \.self) { Text($0).tag($0) }
                    }
                }
                Section("Inventory") {
                    Stepper("Quantity: \(quantity)", value: $quantity, in: 0...9999)
                }
                Section("Specs") {
                    TextField("Actuation (g)", text: $actuation)
                        .keyboardType(.decimalPad)
                    TextField("Bottom Out (g)", text: $bottomOut)
                        .keyboardType(.decimalPad)
                    TextField("Travel (mm)", text: $travel)
                        .keyboardType(.decimalPad)
                }
                Section("Modding") {
                    Toggle("Lubed", isOn: $lubed)
                    if lubed {
                        TextField("Lubricant (Krytox 205g0…)", text: $lubricant)
                    }
                    TextField("Springs", text: $springs)
                }
                Section("Notes") {
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(4...)
                }
            }
            .navigationTitle(isEditing ? "Edit Switch" : "New Switch")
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
        guard let ks = keySwitch else { return }
        name      = ks.name
        brand     = ks.brand
        type      = ks.type
        quantity  = ks.quantity
        lubed     = ks.lubed
        lubricant = ks.lubricant
        springs   = ks.springs
        actuation = ks.actuation > 0 ? String(ks.actuation) : ""
        bottomOut = ks.bottomOut > 0 ? String(ks.bottomOut) : ""
        travel    = ks.travel    > 0 ? String(ks.travel)    : ""
        notes     = ks.notes
    }

    private func save() {
        let ks = keySwitch ?? KeySwitch()
        ks.name      = name
        ks.brand     = brand
        ks.type      = type
        ks.quantity  = quantity
        ks.lubed     = lubed
        ks.lubricant = lubed ? lubricant : ""
        ks.springs   = springs
        ks.actuation = Float(actuation) ?? 0
        ks.bottomOut = Float(bottomOut) ?? 0
        ks.travel    = Float(travel)    ?? 0
        ks.notes     = notes
        if keySwitch == nil { modelContext.insert(ks) }
        try? modelContext.save()
        dismiss()
    }
}
