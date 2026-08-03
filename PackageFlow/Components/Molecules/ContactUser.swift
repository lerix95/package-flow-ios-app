//
//  ContactUser.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 25.01.2026.
//

import SwiftUI

struct ContactUser: View {
    var body: some View {
        HStack {
            HStack(alignment: .center) {
                HStack(alignment: .center, spacing: 8) {
                    Image(.avatarImg)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 48, height: 48)
                        .cornerRadius(radius: 100)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("(900) 00-000-00")
                            .Poppins(.medium, 14)
                            .foregroundStyle(Color(hex: "797979"))
                            .lineLimit(1)
                        
                        Text("User Name")
                            .Poppins(.medium, 16)
                            .foregroundStyle(Color(hex: "080808"))
                            .lineLimit(1)
                    }
                }
                Spacer()
                HStack(alignment: .center, spacing: 12) {
                    IconButton(icon: .message, iconColor: Color(hex: "FF5705"), iconSize: CGSize(width: 20, height: 20), iconPadding: 14, bgColor: Color(hex: "FFFFFF"))
                    
                    IconButton(icon: .phone, iconColor: Color(hex: "FF5705"), iconSize: CGSize(width: 20, height: 20), iconPadding: 14, bgColor: Color(hex: "FFFFFF"))
                }
            }
            .padding(12)
            .background(Color(hex: "F3F3F3"))
            .cornerRadius(radius: 32)
        }
        .padding(.horizontal, 20)
    }
}
