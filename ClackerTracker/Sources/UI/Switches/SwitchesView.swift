import SwiftUI
import SwiftData

struct SwitchesView: View {
    @Query(sort: \KeySwitch.addedAt, order: .reverse) private var switches: [KeySwitch]
    @Environment(\.modelContext) private var modelContext
    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(switches) { ks in
                    NavigationLink(destination: SwitchDetailView(keySwitch: ks)) {
                        SwitchRow(keySwitch: ks)
                    }
                }
                .onDelete(perform: delete)
            }
            .navigationTitle("Switches")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button { showingAdd = true } label: { Image(systemName: "plus") }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
            }
            .sheet(isPresented: $showingAdd) {
                SwitchFormView()
            }
        }
    }

    private func delete(at offsets: IndexSet) {
        for index in offsets { modelContext.delete(switches[index]) }
    }
}

struct SwitchRow: View {
    let keySwitch: KeySwitch

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(keySwitch.name.isEmpty ? "Unnamed Switch" : keySwitch.name)
                .font(.headline)
            HStack(spacing: 8) {
                if !keySwitch.type.isEmpty { Text(keySwitch.type).font(.caption).foregroundStyle(.secondary) }
                if keySwitch.quantity > 0  { Text("\(keySwitch.quantity)x").font(.caption).foregroundStyle(.secondary) }
            }
        }
        .padding(.vertical, 2)
    }
}
