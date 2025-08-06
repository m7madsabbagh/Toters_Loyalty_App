import Testing

@testable import TotersUICore

struct NotoSansArabicFamilyTests {
    
    let currentFontFamily: FontFamilyProtocol = NotoSansArabicFamily()
    
    @Test
    func testFamilyName() {
        #expect(currentFontFamily.font(for: .regular).familyName == "Noto Sans Arabic")
    }
    
    @Test
    func testFontWeightRegular() {
        // Given
        let font = currentFontFamily.font(for: .regular)
        
        // Then
        #expect(font.name == "NotoSansArabic-Regular")
        #expect(font.path == "NotoSansArabic-Regular.ttf")
    }
    
    @Test
    func testFontWeightMedium() {
        // Given
        let font = currentFontFamily.font(for: .medium)
        
        // Then
        #expect(font.name == "NotoSansArabic-Medium")
        #expect(font.path == "NotoSansArabic-Medium.ttf")
    }
    
    @Test
    func testFontWeightSemiBold() {
        // Given
        let font = currentFontFamily.font(for: .semiBold)
        
        // Then
        #expect(font.name == "NotoSansArabic-SemiBold")
        #expect(font.path == "NotoSansArabic-SemiBold.ttf")
    }
    
    @Test
    func testFontWeightBold() {
        // Given
        let font = currentFontFamily.font(for: .bold)
        
        // Then
        #expect(font.name == "NotoSansArabic-Bold")
        #expect(font.path == "NotoSansArabic-Bold.ttf")
    }
    
    @Test
    func testFontWeightBlack() {
        // Given
        let font = currentFontFamily.font(for: .black)
        
        // Then
        #expect(font.name == "NotoSansArabic-Black")
        #expect(font.path == "NotoSansArabic-Black.ttf")
    }
    
    func testFontAdjustedSize() {
        #expect(currentFontFamily.adjustedSize(for: 50) == 51)
    }
}
