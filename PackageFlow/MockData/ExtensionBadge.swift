//
//  ExtensionBadge.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 25.01.2026.
//

import SwiftUI

extension MockDataPackage {

    var badgeTitle: String {
        status
    }
    
    var badgeLabelColor: Color {
        switch status {
        case "Transit":
            return Color(hex: "FF5705")
        case "Arrived":
            return Color(hex: "18BA62")
        default:
            return Color(hex: "F3F3F3")
        }
    }
    
    var badgeBackgroundColor: Color {
        switch status {
        case "Transit":
            return Color(hex: "FFD3BB")
        case "Arrived":
            return Color(hex: "CFF1DF")
        default:
            return Color(hex: "DEDEDE")
        }
    }
    
    var badgeIndicators: [ImageResource] {
        [indicatorImage]
    }
}
