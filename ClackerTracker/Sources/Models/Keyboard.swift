import SwiftData
import Foundation

@Model
final class Keyboard {
    var id:          UUID   = UUID()
    var name:        String = ""
    var brand:       String = ""
    var layout:      String = ""
    var caseMaterial: String = ""
    var caseColor:   String = ""
    var plate:       String = ""
    var pcb:         String = ""
    var mountStyle:  String = ""
    var notes:       String = ""
    var addedAt:     Date   = Date()
    var photoFileNames: String = ""

    @Relationship(deleteRule: .cascade) var builds: [Build] = []

    init() {}

    var photoList: [String] {
        guard !photoFileNames.isEmpty,
              let data = photoFileNames.data(using: .utf8),
              let decoded = try? JSONDecoder().decode([String].self, from: data) else { return [] }
        return decoded
    }
}
