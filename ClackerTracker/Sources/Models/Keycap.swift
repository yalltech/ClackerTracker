import SwiftData
import Foundation

@Model
final class Keycap {
    var id:           UUID   = UUID()
    var name:         String = ""
    var manufacturer: String = ""
    var profile:      String = ""  // Cherry, SA, MT3, OEM, DSA, KAT
    var colorway:     String = ""
    var material:     String = ""  // ABS, PBT
    var legends:      String = ""  // doubleshot, dye-sub, laser
    var notes:        String = ""
    var addedAt:      Date   = Date()
    var photoFileNames: String = ""

    @Relationship(deleteRule: .nullify) var builds: [Build] = []

    init() {}
}
