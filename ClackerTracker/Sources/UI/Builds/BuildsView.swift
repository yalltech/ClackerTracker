import SwiftUI
import SwiftData

struct BuildsView: View {
    @Query(sort: \Build.builtAt, order: .reverse) private var builds: [Build]
    @Environment(\.modelContext) private var modelContext
    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(builds) { build in
                    NavigationLink(destination: BuildDetailView(build: build)) {
                        BuildRow(build: build)
                    }
                }
                .onDelete(perform: delete)
            }
            .navigationTitle("Builds")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button { showingAdd = true } label: { Image(systemName: "plus") }
                }
                ToolbarItem(placement: .navigationBarLeading) { EditButton() }
            }
            .sheet(isPresented: $showingAdd) { BuildFormView() }
        }
    }

    private func delete(at offsets: IndexSet) {
        for index in offsets { modelContext.delete(builds[index]) }
    }
}

struct BuildRow: View {
    let build: Build

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(build.name.isEmpty ? "Unnamed Build" : build.name)
                .font(.headline)
            HStack(spacing: 8) {
                if let kb = build.keyboard  { Text(kb.name).font(.caption).foregroundStyle(.secondary) }
                if let ks = build.switches  { Text(ks.name).font(.caption).foregroundStyle(.secondary) }
            }
        }
        .padding(.vertical, 2)
    }
}
