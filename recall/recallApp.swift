import SwiftUI
import FirebaseCore

@main
struct recallApp: App {
    @StateObject private var appState: AppState
    @StateObject private var noteVM: NoteViewModel

    init() {
        FirebaseApp.configure()
        let container = DIContainer()
        _appState = StateObject(wrappedValue: AppState(container: container))
        _noteVM   = StateObject(wrappedValue: NoteViewModel(noteRepo: container.noteRepo))
    }

    var body: some Scene {
        WindowGroup {
            AppRouter()
                .environmentObject(appState)
                .environmentObject(noteVM)
        }
    }
}
