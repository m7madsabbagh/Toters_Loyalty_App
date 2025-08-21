import SwiftUI

// MARK: - Logic
extension OnboardingView {
    func fillWidth(for idx: Int, total: CGFloat) -> CGFloat {
        if idx < currentIndex { return total }
        if idx == currentIndex { return total * CGFloat(min(progress, 1)) }
        return 0
    }
    
    func next() {
        if currentIndex < items.count - 1 {
            currentIndex += 1
        } else {
            dismiss()
        }
    }
    
    func prev() {
        if currentIndex > 0 {
            currentIndex -= 1
        } else {
            hardResetProgress()
        }
    }
    
    func goNextFromTap() {
        if currentIndex < items.count - 1 {
            currentIndex += 1
        } else {
            dismiss()
        }
    }
    
    func goPrevFromTap() {
        if currentIndex > 0 {
            currentIndex -= 1
        } else {
            hardResetProgress()
        }
    }
    
    func goNextAuto() {
        if currentIndex < max(items.count - 1, 0) {
            currentIndex += 1
        } else {
            dismiss()
        }
    }
    
    func hardResetProgress() {
        withTransaction(Transaction(animation: nil)) { progress = 0 }
    }
}
