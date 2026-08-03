//
//  CardPackage.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 25.01.2026.
//

import SwiftUI

struct CardPackage: View {
    var item: MockDataPackage
    var bgColor: Color
    
    var body: some View {
        Button {
            //
        } label: {
            VStack {
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Image(item.image)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 118, height: 93)
                        Spacer()
                        VStack(alignment: .trailing, spacing: 0) {
                            Text(item.tag)
                                .Poppins(.medium, 24)
                                .foregroundStyle(Color(hex: "080808"))
                                .lineLimit(1)
                                .multilineTextAlignment(.trailing)
                            
                            Text(item.number)
                                .Poppins(.regular, 24)
                                .foregroundStyle(Color(hex: "080808"))
                                .lineLimit(1)
                                .multilineTextAlignment(.trailing)
                        }
                    }
                    
                    HStack(alignment: .center) {
                        VStack(alignment: .leading, spacing: 0) {
                            Text("From")
                                .Poppins(.medium, 14)
                                .foregroundStyle(Color(hex: "797979"))
                               .lineLimit(1)
                            
                            Text(item.from)
                                .Poppins(.medium, 16)
                                .foregroundStyle(Color(hex: "080808"))
                                .lineLimit(1)
                        }
                        Spacer()
                        VStack(alignment: .trailing, spacing: 0) {
                            Text("To")
                                .Poppins(.medium, 14)
                                .foregroundStyle(Color(hex: "797979"))
                               .lineLimit(1)
                            
                            Text(item.to)
                                .Poppins(.medium, 16)
                                .foregroundStyle(Color(hex: "080808"))
                                .lineLimit(1)
                        }
                    }
                    
                    HStack(alignment: .bottom) {
                        Badge(labelBadge: item.badgeTitle, labelColor: item.badgeLabelColor, indicators: item.badgeIndicators, bgColor: item.badgeBackgroundColor)
                        Spacer()
                        VStack(alignment: .trailing, spacing: 0) {
                            Text("Date")
                                .Poppins(.medium, 14)
                                .foregroundStyle(Color(hex: "797979"))
                               .lineLimit(1)
                            
                            Text(item.date.formatted(date: .abbreviated, time: .omitted))
                                .Poppins(.medium, 16)
                                .foregroundStyle(Color(hex: "080808"))
                                .lineLimit(1)
                        }
                    }
                }
            }
            .padding(20)
            .background(bgColor)
            .cornerRadius(radius: 36)
            }
        
        .padding(.horizontal, 20)
    }
}

