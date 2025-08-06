import Testing

@testable import TotersUICore

struct IBMPlexSansArabicFamilyTests {
    
    let currentFontFamily: FontFamilyProtocol = IBMPlexSansArabicFamily()
    
    @Test
    func testFamilyName() {
        #expect(currentFontFamily.font(for: .regular).familyName == "IBM Plex Sans Arabic")
    }
    
    @Test
    func testFontWeightRegular() {
        // Given
        let font = currentFontFamily.font(for: .regular)
        
        // Then
        #expect(font.name == "IBMPlexSansArabic-Regular")
        #expect(font.path == "IBMPlexSansArabic-Regular.ttf")
    }
    
    @Test
    func testFontWeightMedium() {
        // Given
        let font = currentFontFamily.font(for: .medium)
        
        // Then
        #expect(font.name == "IBMPlexSansArabic-Medium")
        #expect(font.path == "IBMPlexSansArabic-Medium.ttf")
    }
    
    @Test
    func testFontWeightSemiBold() {
        // Given
        let font = currentFontFamily.font(for: .semiBold)
        
        // Then
        #expect(font.name == "IBMPlexSansArabic-SemiBold")
        #expect(font.path == "IBMPlexSansArabic-SemiBold.ttf")
    }
    
    @Test
    func testFontWeightBold() {
        // Given
        let font = currentFontFamily.font(for: .bold)
        
        // Then
        #expect(font.name == "IBMPlexSansArabic-Bold")
        #expect(font.path == "IBMPlexSansArabic-Bold.ttf")
    }
    
    @Test
    func testFontWeightBlack() {
        // Given
        let font = currentFontFamily.font(for: .black)
        
        // Then
        #expect(font.name == "IBMPlexSansArabic-Bold")
        #expect(font.path == "IBMPlexSansArabic-Bold.ttf")
    }
    
    func testFontAdjustedSize() {
        #expect(currentFontFamily.adjustedSize(for: 50) == 51)
    }
}
