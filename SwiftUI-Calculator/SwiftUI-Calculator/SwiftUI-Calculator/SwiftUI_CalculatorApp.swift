import SwiftUI

@main
struct SwiftUI_CalculatorApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(GlobalState())
        }
    }
}
