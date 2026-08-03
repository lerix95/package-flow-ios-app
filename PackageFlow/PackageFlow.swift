//
//  PackageFlowApp.swift
//  PackageFlow
//
//  Created by Valeriy Protsenko on 24.01.2026.
//

import SwiftUI
import Combine

class AppViewModel: ObservableObject {
    @Published var isShowOnboarding: Bool = true //UserDefaults
}

@main
struct PackageFlow: App {
    @StateObject var viewModel = AppViewModel()
    var body: some Scene {
        WindowGroup {
            if viewModel.isShowOnboarding {
                OnboardingView()
                    .environmentObject(viewModel)
            } else {
                ContentView()
            }
        }
    }
}
