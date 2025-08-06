import SwiftUI

/// - Source: https://www.figma.com/design/oGZSqmy9sX0eREw5c1hvWP/Customer-Library?node-id=9917-11409&t=V7xmk7sFr1kmLSGW-0
extension Color {
    
    public enum Border {
        
        public enum Default {
            public static let primary = Color(.White._1000)
            public static let secondary = Color(.Black._1000)
        }
        
        public enum Neutrals {
            public static let primary = Color(.Neutral._400)
            public static let secondary = Color(.Neutral._500)
            public static let tertiary = Color(.Manatee._600)
        }
        
        public enum Brand {
            public static let primary = Color(.JungleGreen._600)
            public static let secondary = Color(.JungleGreen._300)
            public static let tertiary = Color(.JungleGreen._200)
        }
        
        public enum Warning {
            public static let primary1 = Color(.LightCoral._600)
            public static let primary2 = Color(.YellowCrayola._600)
            public static let secondary = Color(.FirstDayOfSchool._300)
        }
        
        public enum Error {
            public static let primary = Color(.ImperialRed._600)
            public static let secondary = Color(.ImperialRed._300)
        }
        
        public enum Loyalty {
            public static let primary1 = Color(.SatinSheenGold._600)
            public static let primary2 = Color(.DarkPeriwinkle._600)
        }
        
        public enum tPlus {
            public static let primary = Color(.RomanticVampire._600)
            public static let secondary = Color(.RomanticVampire._200)
            public static let tertiary = Color(.RomanticVampire._400)
        }
    }
}
