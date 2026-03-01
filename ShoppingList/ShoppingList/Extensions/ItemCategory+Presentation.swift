import SwiftUI

extension ItemCategory {

    var sfSymbolName: String {
        switch self {
        case .milk: return "drop.fill"
        case .vegetables: return "carrot.fill"
        case .fruits: return "apple.logo"
        case .breads: return "birthday.cake"
        case .meats: return "flame.fill"
        }
    }

    var color: Color {
        switch self {
        case .milk: return .blue
        case .vegetables: return .green
        case .fruits: return .red
        case .breads: return .orange
        case .meats: return .brown
        }
    }
}
