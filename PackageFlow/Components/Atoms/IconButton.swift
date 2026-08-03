//
//  IconButton.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 25.01.2026.
//

import SwiftUI

struct IconButton: View {
    var icon: ImageResource
    var iconColor: Color
    var iconSize: CGSize = .init(width: 24, height: 24)
    var iconPadding: CGFloat
    var bgColor: Color
    
    var body: some View {
        
        Button {
            //
        } label: {
            Image(icon)
                .resizable()
                .scaledToFit()
                .foregroundStyle(iconColor)
                .frame(width: iconSize.width, height: iconSize.height)
                .padding(iconPadding)
                .background(bgColor)
                .cornerRadius(radius: 100)
        }
    }
}
