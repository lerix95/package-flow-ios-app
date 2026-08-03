//
//  ContentView.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 24.01.2026.
//

import SwiftUI

struct ContentView: View {
    private var mockDataPackage = MockDataPackage.getDataPackege()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Header()
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .center, spacing: 20) {
                    VStack(alignment: .center, spacing: 12) {
                        MapCover()
                        ContactUser()
                        VStack(alignment: .leading, spacing: 12) {
                            ForEach(mockDataPackage) { item in
                                CardPackage(item: item, bgColor: item.backgroundColor)
                            }
                        }
                    }
                    PrimaryButton(labelButton: "Tracking", imageButton: .tracking) {
                        //
                    }
                    .padding(.horizontal, 20)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
