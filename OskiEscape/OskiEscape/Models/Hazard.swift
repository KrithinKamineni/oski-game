import Foundation

enum Hazard {
    case flood
    case gasLeak
    case mud

    static let all: [Hazard] = [.flood, .gasLeak, .mud]

    var title: String {
        switch self {
        case .flood:   return "Flood"
        case .gasLeak: return "Gas leak"
        case .mud:     return "Mud"
        }
    }

    var iconName: String {
        switch self {
        case .flood:   return "drop.fill"
        case .gasLeak: return "flame.fill"
        case .mud:     return "circle.fill"
        }
    }

    // e.g. "C2 is flooded."
    func cellClue(for cell: Position) -> String {
        switch self {
        case .flood:   return "\(cell.name) is flooded."
        case .gasLeak: return "\(cell.name) has a gas leak."
        case .mud:     return "\(cell.name) is blocked by mud."
        }
    }

    // lineName is text like "Row 4" or "Column C"
    // e.g. "Row 4 is flooded except D4."
    func lineClue(lineName: String, except gap: Position) -> String {
        switch self {
        case .flood:   return "\(lineName) is flooded except \(gap.name)."
        case .gasLeak: return "\(lineName) has gas leaks except \(gap.name)."
        case .mud:     return "\(lineName) is blocked by mud except \(gap.name)."
        }
    }
}