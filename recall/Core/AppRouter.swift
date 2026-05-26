import SwiftUI

struct AppRouter: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        Group {
            if appState.currentUser != nil {
                HomeView()
            } else {
                AuthView()
            }
        }
        .animation(.easeInOut, value: appState.currentUser != nil)
    }
}
