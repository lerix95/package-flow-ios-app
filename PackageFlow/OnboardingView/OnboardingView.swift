//
//  OnboardingView.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 24.01.2026.
//

import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var appViewModel: AppViewModel
    
    private let packages = MockDataPackage.getDataPackege()
    
    var body: some View {
        VStack(alignment: .center) {
            VStack(alignment: .center, spacing: 28) {
                VStack(alignment: .center, spacing: 4) {
                    HStack(alignment: .center, spacing: 8) {
                        Image(.box)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)
                            .foregroundStyle(Color(hex: "FF5705"))
                        
                        Text("3000+ Successful Delivery")
                            .Poppins(.medium, 16)
                            .foregroundStyle(Color(hex: "FF5705"))
                            .lineLimit(1)
                    }
                    VStack(alignment: .center, spacing: 0) {
                        Text("Your Ultimate")
                            .Poppins(.regular, 28)
                            .foregroundStyle(Color(hex: "080808"))
                            .lineLimit(1)
                        
                        Text("Shipping Company")
                            .Poppins(.semiBold, 28)
                            .foregroundStyle(LinearGradient(colors: [Color(hex: "FE8227"), Color(hex: "FF5705")], startPoint: .leading, endPoint: .trailing))
                            .lineLimit(1)
                    }
                }
                VStack(alignment: .center, spacing: 16) {
                    Image(.promoImg)
                        .resizable()
                        .scaledToFit()
                    
                    Badge(labelBadge: "\(packages.count) active packages", labelColor: Color(hex: "080808"), indicators: packages.map { $0.indicatorImage }, bgColor: Color(hex: "F3F3F3"))
                }
                Spacer()
                PrimaryButton(labelButton: "Check your packages", imageButton: .arrow) {
                    appViewModel.isShowOnboarding = false
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 80)
    }
}
