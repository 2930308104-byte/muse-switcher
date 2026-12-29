import SwiftUI

@main
struct MuseSwitcherApp: App {
    @StateObject private var store = AccountStore()
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ContentView()
                // Full-screen window: never let the root view size itself
                // to a fixed / legacy size. The window (and its launch
                // screen) now reports the real device size, so this
                // fills iPhone 17 Pro Max edge to edge instead of
                // letterboxing with black bars top and bottom.
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .environmentObject(store)
                .onChange(of: scenePhase) { _, newPhase in
                    if newPhase == .background {
                        // Refresh the accounts.json cookie mirror before
                        // suspension. The logins themselves live in each
                        // account's persistent data store; saveAllCookies
                        // runs under a background task so the async cookie
                        // reads are not cut off half-way.
                        WebViewManager.shared.saveAllCookies(into: store)
                    }
                }
        }
    }
}
