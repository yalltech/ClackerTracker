import SwiftUI
import SwiftData

struct KeyboardsView: View {
    @Query(sort: \Keyboard.addedAt, order: .reverse) private var keyboards: [Keyboard]
    @Environment(\.modelContext) private var modelContext
    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(keyboards) { keyboard in
                    NavigationLink(destination: KeyboardDetailView(keyboard: keyboard)) {
                        KeyboardRow(keyboard: keyboard)
                    }
                }
                .onDelete(perform: delete)
            }
            .navigationTitle("Keyboards")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button { showingAdd = true } label: { Image(systemName: "plus") }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
            }
            .sheet(isPresented: $showingAdd) {
                KeyboardFormView()
            }
        }
    }

    private func delete(at offsets: IndexSet) {
        for index in offsets { modelContext.delete(keyboards[index]) }
    }
}

struct KeyboardRow: View {
    let keyboard: Keyboard

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(keyboard.name.isEmpty ? "Unnamed Keyboard" : keyboard.name)
                .font(.headline)
            HStack(spacing: 8) {
                if !keyboard.brand.isEmpty  { Text(keyboard.brand).font(.caption).foregroundStyle(.secondary) }
                if !keyboard.layout.isEmpty { Text(keyboard.layout).font(.caption).foregroundStyle(.secondary) }
            }
        }
        .padding(.vertical, 2)
    }
}
