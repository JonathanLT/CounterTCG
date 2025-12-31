//
//  AppThemeManager.swift
//  CounterTCG
//
//  Created by Jonathan LOQUET on 02/01/2026.
//


import SwiftUI
import Combine

final class AppThemeManager: ObservableObject {

    @AppStorage("app_theme")
    private var storedTheme: String = AppTheme.system.rawValue

    @Published var theme: AppTheme = .system

    init() {
        theme = AppTheme(rawValue: storedTheme) ?? .system
    }

    func setTheme(_ newTheme: AppTheme) {
        theme = newTheme
        storedTheme = newTheme.rawValue
    }
}
