import Testing
import SwiftUI

@testable import TotersUICore

struct ShadowTypesTests {
    
    @Test
    func testShadowTypeCard() {
        // Given
        let shadowType = ShadowType.card
        
        // Then
        #expect(shadowType.properties.color == Color(.Black._1000).opacity(0.05))
        #expect(shadowType.properties.radius == 4)
        #expect(shadowType.properties.x == 0)
        #expect(shadowType.properties.y == 0)
    }
    
    @Test
    func testShadowTypeService() {
        // Given
        let shadowType = ShadowType.service
        
        // Then
        #expect(shadowType.properties.color == Color(.Black._1000).opacity(0.08))
        #expect(shadowType.properties.radius == 10)
        #expect(shadowType.properties.x == 0)
        #expect(shadowType.properties.y == 4)
    }
    
    @Test
    func testShadowTypeOverlay() {
        // Given
        let shadowType = ShadowType.overlay
        
        // Then
        #expect(shadowType.properties.color == Color(.Black._1000).opacity(0.03))
        #expect(shadowType.properties.radius == 10)
        #expect(shadowType.properties.x == 0)
        #expect(shadowType.properties.y == -6)
    }
    
    @Test
    func testShadowTypeNavigation() {
        // Given
        let shadowType = ShadowType.navigation
        
        // Then
        #expect(shadowType.properties.color == Color(.Black._1000).opacity(0.03))
        #expect(shadowType.properties.radius == 10)
        #expect(shadowType.properties.x == 0)
        #expect(shadowType.properties.y == 6)
    }
    
    @Test
    func testShadowTypeItem() {
        // Given
        let shadowType = ShadowType.item
        
        // Then
        #expect(shadowType.properties.color == Color(.Black._1000).opacity(0.08))
        #expect(shadowType.properties.radius == 16)
        #expect(shadowType.properties.x == 0)
        #expect(shadowType.properties.y == 2)
    }
    
    @Test
    func testShadowTypeBanner() {
        // Given
        let shadowType = ShadowType.banner
        
        // Then
        #expect(shadowType.properties.color == Color(.Black._1000).opacity(0.08))
        #expect(shadowType.properties.radius == 16)
        #expect(shadowType.properties.x == 0)
        #expect(shadowType.properties.y == 0)
    }
}
