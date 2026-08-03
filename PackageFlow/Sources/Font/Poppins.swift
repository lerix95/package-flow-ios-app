//
//  DMSans.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 25.01.2026.
//
import SwiftUI

extension Text {
    func Poppins(_ font: Poppins, _ size: CGFloat) -> some View {
        self
            .font(.custom(font.rawValue, size: size))
    }
}

enum Poppins: String {
    case thin = "Poppins-Thin"
    case extraLight = "Poppins-ExtraLight"
    case light = "Poppins-Light"
    case regular = "Poppins-Regular"
    case medium = "Poppins-Medium"
    case semiBold = "Poppins-SemiBold"
    case bold = "Poppins-Bold"
    case extraBold = "Poppins-ExtraBold"
    case black = "Poppins-Black"
}
