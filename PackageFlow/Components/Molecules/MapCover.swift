//
//  MapCover.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 25.01.2026.
//

import SwiftUI

struct MapCover: View {
    var body: some View {
        ZStack(alignment: .center) {
            Rectangle()
                .fill(Color(hex: "FF5705").opacity(0.08))
                .frame(maxWidth: .infinity)
                .frame(height: 228)
                .cornerRadius(radius: 36)
            
            Image(.mapImg)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .frame(height: 212)
                .cornerRadius(radius: 28)
                .padding(8)
        }
        .padding(.horizontal, 20)
    }
}
