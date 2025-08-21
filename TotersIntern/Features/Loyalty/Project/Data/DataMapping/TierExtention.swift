import Foundation
import SwiftUI

public extension Tier {
    var displayName: String {
        name.capitalized
    }

    var color: Color {
        switch name.lowercased() {
        case "green": return Color(red:   0/255, green: 180/255, blue: 146/255)
        case "gold":  return Color(red: 201/255, green: 158/255, blue:  77/255)
        default:      return .gray
        }
    }

    var iconName: String {
        switch name.lowercased() {
        case "green": return "crown"
        case "gold":  return "gold crown"
        default:      return "questionmark"
        }
    }

    var rewardPoints: String {
        switch name.lowercased() {
        case "green": return "LBP 2,000 = 60 points"
        case "gold":  return "LBP 2,000 = 120 points"
        default:      return "-"
        }
    }
}

