import Testing
import SwiftUI

@testable import TotersUICore

struct GradientTypeTests {
    
    @Test
    func testGradientOrientationHorizontal() {
        // Given
        let orientation = GradientType.Orientation.horizontal
        
        // Then
        #expect(orientation.startPoint == .leading)
        #expect(orientation.endPoint == .trailing)
    }
    
    @Test
    func testGradientOrientationVertical() {
        // Given
        let orientation = GradientType.Orientation.vertical
        
        // Then
        #expect(orientation.startPoint == .top)
        #expect(orientation.endPoint == .bottom)
    }
    
    @Test
    func testGradientTypeGreen() {
        // Given
        let gradientType = GradientType.green
        
        // Then
        #expect(gradientType.colors == [Color(.JungleGreen._600), Color(.JungleGreen._900)])
    }
    
    @Test
    func testGradientTypeVampire() {
        // Given
        let gradientType = GradientType.vampire
        
        // Then
        #expect(gradientType.colors == [Color(.RomanticVampire._600), Color(.RomanticVampire._800)])
    }
    
    @Test
    func testGradientTypeSkeleton() {
        // Given
        let gradientType = GradientType.skeleton
        
        // Then
        #expect(gradientType.colors == [Color(.Neutral._300), Color(.Neutral._500)])
    }
    
    @Test
    func testGradientTypeBlack() {
        // Given
        let gradientType = GradientType.black
        
        // Then
        #expect(gradientType.colors == [Color(.Black._600), Color(.Black._800)])
    }
 
    @Test
    func testGradientTypeWhite() {
        // Given
        let gradientType = GradientType.white
        
        // Then
        #expect(gradientType.colors == [.clear, Color(.White._1000)])
    }
}
