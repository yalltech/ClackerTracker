import SwiftUI

struct BuildDetailView: View {
    let build: Build
    @State private var showingEdit = false

    var body: some View {
        List {
            Section("Build") {
                LabeledContent("Name", value: build.name)
                if let kb = build.keyboard { LabeledContent("Keyboard", value: kb.name) }
                if let ks = build.switches { LabeledContent("Switches", value: ks.name) }
                if let kc = build.keycaps  { LabeledContent("Keycaps",  value: kc.name) }
            }
            if !build.foams.isEmpty {
                Section("Mods") {
                    LabeledContent("Foam / Dampening", value: build.foams)
                    if !build.mods.isEmpty { LabeledContent("Other Mods", value: build.mods) }
                }
            }
            if !build.notes.isEmpty {
                Section("Notes") {
                    Text(build.notes).foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle(build.name.isEmpty ? "Build" : build.name)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Edit") { showingEdit = true }
            }
        }
        .sheet(isPresented: $showingEdit) {
            BuildFormView(build: build)
        }
    }
}
