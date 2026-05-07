import SwiftUI

enum Layout {
    
    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
    }
    
    enum Radius {
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 24
    }
    
    enum Responsive {
        static func horizontalPadding(_ geometry: GeometryProxy) -> CGFloat {
            geometry.size.width * 0.05
        }
        
        static func screenWidth(_ geometry: GeometryProxy, ratio: CGFloat) -> CGFloat {
            geometry.size.width * ratio
        }
        
        static func screenHeight(_ geometry: GeometryProxy, ratio: CGFloat) -> CGFloat {
            geometry.size.height * ratio
        }
    }
}
