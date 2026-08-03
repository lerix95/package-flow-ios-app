//
//  ExtensionBGColor.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 25.01.2026.
//

import SwiftUI

extension MockDataPackage {
    var backgroundColor: Color {
        switch status {
        case "Transit":
            return Color(hex: "FF5705").opacity(0.08)
        case "Arrived":
            return Color(hex: "18BA62").opacity(0.08)
        default:
            return Color(hex: "F3F3F3")
        }
    }
}
