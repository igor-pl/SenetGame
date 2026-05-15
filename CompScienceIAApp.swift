import SwiftUI
import SwiftData

@main
struct CompScienceIAApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: SettingsData.self)
    }
}
