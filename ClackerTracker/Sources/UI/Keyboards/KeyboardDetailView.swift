import SwiftUI

struct KeyboardDetailView: View {
    let keyboard: Keyboard
    @State private var showingEdit = false

    var body: some View {
        List {
            Section("Identity") {
                LabeledContent("Name",    value: keyboard.name)
                LabeledContent("Brand",   value: keyboard.brand)
                LabeledContent("Layout",  value: keyboard.layout)
            }
            Section("Construction") {
                LabeledContent("Case",     value: "\(keyboard.caseMaterial) \(keyboard.caseColor)".trimmingCharacters(in: .whitespaces))
                LabeledContent("Plate",    value: keyboard.plate)
                LabeledContent("PCB",      value: keyboard.pcb)
                LabeledContent("Mount",    value: keyboard.mountStyle)
            }
            if !keyboard.notes.isEmpty {
                Section("Notes") {
                    Text(keyboard.notes)
                        .foregroundStyle(.secondary)
                }
            }
            if !keyboard.builds.isEmpty {
                Section("Builds") {
                    ForEach(keyboard.builds) { build in
                        Text(build.name.isEmpty ? "Unnamed Build" : build.name)
                    }
                }
            }
        }
        .navigationTitle(keyboard.name.isEmpty ? "Keyboard" : keyboard.name)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Edit") { showingEdit = true }
            }
        }
        .sheet(isPresented: $showingEdit) {
            KeyboardFormView(keyboard: keyboard)
        }
    }
}
