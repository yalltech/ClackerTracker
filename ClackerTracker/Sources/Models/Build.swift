import SwiftData
import Foundation

@Model
final class Build {
    var id:        UUID   = UUID()
    var name:      String = ""
    var foams:     String = ""
    var mods:      String = ""
    var notes:     String = ""
    var builtAt:   Date   = Date()
    var photoFileNames: String = ""

    var keyboard:  Keyboard?
    var switches:  KeySwitch?
    var keycaps:   Keycap?

    init() {}
}
