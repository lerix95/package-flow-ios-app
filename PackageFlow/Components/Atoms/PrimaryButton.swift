//
//  PrimaryButton.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 25.01.2026.
//

import SwiftUI

struct PrimaryButton: View {
    var labelButton: String
    var imageButton: ImageResource
    var actionButton: () -> Void
    init(labelButton: String, imageButton: ImageResource, actionButton: @escaping () -> Void) {
        self.labelButton = labelButton
        self.imageButton = imageButton
        self.actionButton = actionButton
    }
    
    var body: some View {
        Button {
            actionButton()
        } label: {
                HStack(alignment: .center, spacing: 8) {
                    Text(labelButton)
                        .Poppins(.medium, 16)
                        .foregroundStyle(Color(hex: "FFFFFF"))
                        .lineLimit(1)
                    Image(imageButton)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                        .foregroundStyle(Color(hex: "FFFFFF"))
                }
                .padding(.vertical, 16)
                .frame(maxWidth: .infinity)
                .background(LinearGradient(colors: [Color(hex: "FE8227"), Color(hex: "FF5705")], startPoint: .leading, endPoint: .trailing))
                .cornerRadius(radius: 32)
        }
    }
}
