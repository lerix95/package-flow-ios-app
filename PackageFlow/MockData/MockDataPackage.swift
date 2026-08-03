//
//  MockDataPackage.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 25.01.2026.
//

import Foundation

struct MockDataPackage: Identifiable {
    let id = UUID().uuidString
    var tag: String
    var number: String
    var from: String
    var to: String
    var date: Date
    var status: String
    var indicator: String
    var image: String
    
    static func getDataPackege() -> [MockDataPackage] {
        [
            MockDataPackage(tag: "#ER-ML", number: "550-145-17L", from: "London, UK", to: "Kaliningrad, RU", date: .now, status: "Transit", indicator: "TransitIndicator", image: "boxImg"),
            MockDataPackage(tag: "#ER-ML", number: "271-029-33P", from: "Tokio, JP", to: "Kaliningrad, RU", date: .now, status: "Arrived", indicator: "ArrivedIndicator", image: "boxImg")
        ]
    }
}
