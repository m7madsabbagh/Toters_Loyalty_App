import SwiftUI

/// - Source: https://www.figma.com/design/oGZSqmy9sX0eREw5c1hvWP/Customer-Library?node-id=9917-9187&t=V7xmk7sFr1kmLSGW-0
extension Color {
    
    public enum Background {
        
        public enum Default {
            public static let primary = Color(.Neutral._100)
            public static let secondary = Color(.White._1000)
            public static let tertiary = Color(.Black._1000)
        }
        
        public enum Neutrals {
            public static let primary = Color(.Neutral._400)
            public static let secondary = Color(.Neutral._300)
            public static let tertiary = Color(.Neutral._200)
            public static let disabled = Color(.Neutral._500)
            public static let dark1 = Color(.Manatee._600)
            public static let dark2 = Color(.Neutral._1000)
        }
        
        public enum Brand {
            public static let primary = Color(.JungleGreen._600)
            public static let secondary = Color(.JungleGreen._200)
            public static let tertiary1 = Color(.JungleGreen._100)
            public static let tertiary2 = Color(.JungleGreen._50)
            public static let dark = Color(.JungleGreen._800)
        }
        
        public enum Warning {
            public static let primary1 = Color(.YellowCrayola._600)
            public static let primary2 = Color(.YellowCrayola._600)
            public static let primary3 = Color(.FirstDayOfSchool._200)
            public static let secondary = Color(.FirstDayOfSchool._600)
            public static let tertiary = Color(.Flame._200)
        }
        
        public enum Error {
            public static let primary = Color(.ImperialRed._600)
            public static let secondary = Color(.ImperialRed._200)
            public static let tertiary1 = Color(.ImperialRed._100)
            public static let tertiary2 = Color(.ImperialRed._50)
        }
        
        public enum Information {
            public static let primary = Color(.BleuDeFrance._200)
            public static let secondary = Color(.BleuDeFrance._250)
        }
        
        public enum Promotion {
            public static let primary = Color(.Flame._100)
            public static let secondary = Color(.Flame._200)
        }
        
        public enum Loyalty {
            public static let primary1 = Color(.AuberginePerl._600)
            public static let primary2 = Color(.SatinSheenGold._600)
            public static let primary3 = Color(.DarkPeriwinkle._600)
            public static let secondary1 = Color(.AuberginePerl._200)
            public static let secondary2 = Color(.SatinSheenGold._200)
            public static let secondary3 = Color(.DarkPeriwinkle._200)
            public static let tertiary = Color(.SatinSheenGold._500)
        }
        
        public enum tPlus {
            public static let primary = Color(.RomanticVampire._600)
            public static let secondary = Color(.RomanticVampire._100)
            public static let tertiary = Color(.RomanticVampire._200)
        }
    }
}
