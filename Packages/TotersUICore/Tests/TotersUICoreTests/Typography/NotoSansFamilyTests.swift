import Testing

@testable import TotersUICore

struct NotoSansFamilyTests {
    
    let currentFontFamily: FontFamilyProtocol = NotoSansFamily()
    
    @Test
    func testFamilyName() {
        #expect(currentFontFamily.font(for: .regular).familyName == "Noto Sans")
    }
    
    @Test
    func testFontWeightRegular() {
        // Given
        let font = currentFontFamily.font(for: .regular)
        
        // Then
        #expect(font.name == "NotoSans-Regular")
        #expect(font.path == "NotoSans-Regular.ttf")
    }
    
    @Test
    func testFontWeightMedium() {
        // Given
        let font = currentFontFamily.font(for: .medium)
        
        // Then
        #expect(font.name == "NotoSans-Medium")
        #expect(font.path == "NotoSans-Medium.ttf")
    }
    
    @Test
    func testFontWeightSemiBold() {
        // Given
        let font = currentFontFamily.font(for: .semiBold)
        
        // Then
        #expect(font.name == "NotoSans-SemiBold")
        #expect(font.path == "NotoSans-SemiBold.ttf")
    }
    
    @Test
    func testFontWeightBold() {
        // Given
        let font = currentFontFamily.font(for: .bold)
        
        // Then
        #expect(font.name == "NotoSans-Bold")
        #expect(font.path == "NotoSans-Bold.ttf")
    }
    
    @Test
    func testFontWeightBlack() {
        // Given
        let font = currentFontFamily.font(for: .black)
        
        // Then
        #expect(font.name == "NotoSans-Black")
        #expect(font.path == "NotoSans-Black.ttf")
    }
    
    func testFontAdjustedSize() {
        #expect(currentFontFamily.adjustedSize(for: 50) == 50)
    }
}
