import SwiftUI
@main
struct VibeZodiacApp: App {
    init() {
        SupabaseManager.shared.initialize()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
