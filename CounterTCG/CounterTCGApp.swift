//
//  CounterTCGApp.swift
//  CounterTCG
//
//  Created by Jonathan LOQUET on 31/12/2025.
//

import SwiftUI
import SwiftData

enum AppLanguage {
    static func current() -> String {
        let lang = UserDefaults.standard.string(forKey: "app_language") ?? "system"

        if lang == "system" {
            return Locale.preferredLanguages.first?.components(separatedBy: "-").first ?? "en"
        }
        return lang
    }
}

enum AppTheme: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system: return "Système"
        case .light: return "Clair"
        case .dark: return "Sombre"
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .system:
            return nil
        case .light:
            return .light
        case .dark:
            return .dark
        }
    }
}

@main
struct CounterTCGApp: App {
    @AppStorage("app_theme") private var appTheme: String = "light"
    @StateObject private var themeManager = AppThemeManager()

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(themeManager)
                .preferredColorScheme(themeManager.theme.colorScheme)
        }
        .modelContainer(sharedModelContainer)
    }
    
    private var colorScheme: ColorScheme? {
        switch AppTheme(rawValue: appTheme) {
        case .light:
            return .light
        case .dark:
            return .dark
        default:
            return nil // suit le système
        }
    }

}
