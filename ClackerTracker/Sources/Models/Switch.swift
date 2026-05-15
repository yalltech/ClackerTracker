import SwiftData
import Foundation

@Model
final class KeySwitch {
    var id:          UUID   = UUID()
    var name:        String = ""
    var brand:       String = ""
    var type:        String = ""   // Linear, Tactile, Clicky
    var quantity:    Int    = 0
    var lubed:       Bool   = false
    var lubricant:   String = ""
    var springs:     String = ""
    var actuation:   Float  = 0    // grams
    var bottomOut:   Float  = 0    // grams
    var travel:      Float  = 0    // mm
    var notes:       String = ""
    var addedAt:     Date   = Date()
    var photoFileNames: String = ""

    @Relationship(deleteRule: .nullify) var builds: [Build] = []

    init() {}
}
