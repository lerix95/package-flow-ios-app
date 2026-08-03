//
//  ExtensionIndicator.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 25.01.2026.
//

import SwiftUI

extension MockDataPackage {
    var indicatorImage: ImageResource {
        switch status {
        case "Transit":
            return .transitIndicator
        case "Arrived":
            return .arrivedIndicator
        default:
            return .notFoundIndicator
        }
    }
}
