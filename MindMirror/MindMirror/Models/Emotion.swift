import SwiftUI

enum Emotion: String, CaseIterable {
    case stressed = "Stressed"
    case neutral = "Neutral"
    case focused = "Focused"

    var color: Color {
        switch self {
        case .stressed: return .red
        case .neutral: return .blue
        case .focused: return .green
        }
    }

    func next() -> Emotion {
        let all = Emotion.allCases
        let index = all.firstIndex(of: self) ?? 0
        return all[(index + 1) % all.count]
    }
}
