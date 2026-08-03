//
//  Header.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 25.01.2026.
//

import SwiftUI

struct Header: View {
    var body: some View {
        HStack(alignment: .center) {
            IconButton(icon: .car, iconColor: Color(hex: "080808"), iconSize: CGSize(width: 24, height: 24), iconPadding: 10, bgColor: Color(hex: "F3F3F3"))
            Spacer()
            Text("Packages")
                .Poppins(.medium, 16)
                .foregroundStyle(Color(hex: "080808"))
                .lineLimit(1)
                .multilineTextAlignment(.center)
            Spacer()
            IconButton(icon: .share, iconColor: Color(hex: "080808"), iconSize: CGSize(width: 24, height: 24), iconPadding: 10, bgColor: Color(hex: "F3F3F3"))
        }
        .padding(.horizontal, 20)
    }
}
