import Foundation
import FirebaseFirestore

protocol NoteRepositoryProtocol {
    func observeNotes(
        for userID: String,
        onChange: @escaping ([Note]) -> Void
    ) -> ListenerRegistration

    func createNote(_ note: Note) async throws
    func saveNote(_ note: Note) async throws
    func deleteNote(id: String) async throws
}
