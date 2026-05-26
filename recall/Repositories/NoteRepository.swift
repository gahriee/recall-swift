import FirebaseFirestore

final class NoteRepository: NoteRepositoryProtocol {
    private let db = Firestore.firestore()

    func observeNotes(
        for userID: String,
        onChange: @escaping ([Note]) -> Void
    ) -> ListenerRegistration {
        db.collection(Constants.notes)
            .whereField("userID", isEqualTo: userID)
            .addSnapshotListener { snapshot, _ in
                guard let documents = snapshot?.documents else { return }
                let notes = documents
                    .compactMap { Note(document: $0.data(), id: $0.documentID) }
                    .sorted { $0.updatedAt > $1.updatedAt }
                onChange(notes)
            }
    }

    func createNote(_ note: Note) async throws {
        try await db.collection(Constants.notes).document(note.id).setData(note.toMap)
    }

    func saveNote(_ note: Note) async throws {
        try await db.collection(Constants.notes).document(note.id).setData(note.toMap, merge: true)
    }

    func deleteNote(id: String) async throws {
        try await db.collection(Constants.notes).document(id).delete()
    }
}
