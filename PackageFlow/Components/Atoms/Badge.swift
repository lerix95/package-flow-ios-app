//
//  Badge.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 25.01.2026.
//

import SwiftUI

struct Badge: View {
    let labelBadge: String
    let labelColor: Color
    let indicators: [ImageResource]
    let bgColor: Color
    init(labelBadge: String, labelColor: Color, indicators: [ImageResource], bgColor: Color) {
        self.labelBadge = labelBadge
        self.labelColor = labelColor
        self.indicators = indicators
        self.bgColor = bgColor
    }
    
    var body: some View {
        HStack(spacing: 4) {
            Text(labelBadge)
                .Poppins(.medium, 12)
                .foregroundStyle(labelColor)
            
            HStack(spacing: -4) {
                ForEach(indicators, id: \.self) { indicator in
                    Image(indicator)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 10, height: 10)
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 4)
        .background(bgColor)
        .clipShape(Capsule())
    }
}
