import Testing

@testable import TotersUICore

struct FontStyleTests {

    @Test
    func testFontStyleSize() {
        #expect(FontStyle.display1.size == 50)
        #expect(FontStyle.display2.size == 40)
        #expect(FontStyle.h1.size == 30)
        #expect(FontStyle.h2.size == 24)
        #expect(FontStyle.h3.size == 20)
        #expect(FontStyle.h4.size == 18)
        #expect(FontStyle.body1.size == 16)
        #expect(FontStyle.body2.size == 14)
        #expect(FontStyle.body3.size == 12)
        #expect(FontStyle.tiny.size == 10)
        #expect(FontStyle.micro.size == 8)
    }

    @Test
    func testFontStyleRelativeTo() {
        #expect(FontStyle.display1.relativeTo == .largeTitle)
        #expect(FontStyle.display2.relativeTo == .largeTitle)
        #expect(FontStyle.h1.relativeTo == .title)
        #expect(FontStyle.h2.relativeTo == .title2)
        #expect(FontStyle.h3.relativeTo == .title3)
        #expect(FontStyle.h4.relativeTo == .headline)
        #expect(FontStyle.body1.relativeTo == .body)
        #expect(FontStyle.body2.relativeTo == .subheadline)
        #expect(FontStyle.body3.relativeTo == .caption)
        #expect(FontStyle.tiny.relativeTo == .caption2)
        #expect(FontStyle.micro.relativeTo == .caption2)
    }
}
