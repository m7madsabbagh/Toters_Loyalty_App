import SwiftUI

/// - Source: https://www.figma.com/design/oGZSqmy9sX0eREw5c1hvWP/Customer-Library?node-id=9917-12270&t=V7xmk7sFr1kmLSGW-0
extension Color {
    
    public enum Icon {
        
        public enum Default {
            public static let primary = Color(.Black._1000)
            public static let secondary = Color(.White._1000)
        }
        
        public enum Neutrals {
            public static let primary = Color(.Black._100)
            public static let secondary = Color(.White._1000)
            public static let tertiary = Color(.Neutral._400)
            public static let disabled = Color(.Neutral._500)
            public static let dark1 = Color(.Neutral._900)
            public static let dark2 = Color(.Manatee._1000)
            public static let store = Color(.Manatee._900)
        }
        
        public enum Brand {
            public static let primary = Color(.JungleGreen._600)
            public static let secondary = Color(.JungleGreen._100)
        }
        
        public enum Warning {
            public static let primary = Color(.LightCoral._600)
            public static let secondary = Color(.FirstDayOfSchool._800)
        }
        
        public enum Error {
            public static let primary = Color(.ImperialRed._600)
        }
        
        public enum Information {
            public static let primary = Color(.BleuDeFrance._600)
        }
        
        public enum Promotion {
            public static let primary = Color(.Flame._600)
        }
        
        public enum Loyalty {
            public static let primary1 = Color(.AuberginePerl._600)
            public static let primary2 = Color(.SatinSheenGold._600)
            public static let primary3 = Color(.DarkPeriwinkle._600)
        }
        
        public enum Rating {
            public static let primary1 = Color(.YellowCrayola._600)
            public static let primary2 = Color(.Jonquil._600)
        }
        
        public enum tPlus {
            public static let primary = Color(.RomanticVampire._600)
            public static let secondary = Color(.RomanticVampire._200)
        }
    }
}
