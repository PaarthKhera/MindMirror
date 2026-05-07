import SwiftUI

struct DecisionEngine {
    func message(for emotion: Emotion) -> String {
        switch emotion {
        case .stressed: return "Relax and breathe"
        case .neutral: return "Stay steady"
        case .focused: return "Keep going"
        }
    }
}
