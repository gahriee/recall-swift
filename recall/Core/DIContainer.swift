import Foundation

final class DIContainer {
    let authRepo: AuthRepositoryProtocol
    let noteRepo: NoteRepositoryProtocol

    init(
        authRepo: AuthRepositoryProtocol = AuthRepository(),
        noteRepo: NoteRepositoryProtocol = NoteRepository()
    ) {
        self.authRepo = authRepo
        self.noteRepo = noteRepo
    }
}
