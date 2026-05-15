import SwiftUI
import SwiftData

struct KeycapsView: View {
    @Query(sort: \Keycap.addedAt, order: .reverse) private var keycaps: [Keycap]
    @Environment(\.modelContext) private var modelContext
    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(keycaps) { keycap in
                    NavigationLink(destination: KeycapDetailView(keycap: keycap)) {
                        KeycapRow(keycap: keycap)
                    }
                }
                .onDelete(perform: delete)
            }
            .navigationTitle("Keycaps")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button { showingAdd = true } label: { Image(systemName: "plus") }
                }
                ToolbarItem(placement: .navigationBarLeading) { EditButton() }
            }
            .sheet(isPresented: $showingAdd) { KeycapFormView() }
        }
    }

    private func delete(at offsets: IndexSet) {
        for index in offsets { modelContext.delete(keycaps[index]) }
    }
}

struct KeycapRow: View {
    let keycap: Keycap

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(keycap.name.isEmpty ? "Unnamed Keycap Set" : keycap.name)
                .font(.headline)
            HStack(spacing: 8) {
                if !keycap.profile.isEmpty  { Text(keycap.profile).font(.caption).foregroundStyle(.secondary) }
                if !keycap.colorway.isEmpty { Text(keycap.colorway).font(.caption).foregroundStyle(.secondary) }
            }
        }
        .padding(.vertical, 2)
    }
}
