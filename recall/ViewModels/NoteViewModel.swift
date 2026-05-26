import Foundation
import FirebaseFirestore

@MainActor
final class NoteViewModel: ObservableObject {
    @Published var notes: [Note] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let noteRepo: NoteRepositoryProtocol
    private var listener: ListenerRegistration?

    init(noteRepo: NoteRepositoryProtocol) {
        self.noteRepo = noteRepo
    }

    // MARK: - Lifecycle

    func startObserving(userID: String) {
        isLoading = true
        listener = noteRepo.observeNotes(for: userID) { [weak self] updated in
            self?.notes     = updated
            self?.isLoading = false
        }
    }

    func stopObserving() {
        listener?.remove()
        notes = []
    }

    // MARK: - CRUD

    func createNote(userID: String, title: String, body: String) async {
        let now  = Date()
        let note = Note(
            userID:    userID,
            title:     title.trimmingCharacters(in: .whitespacesAndNewlines),
            body:      body.trimmingCharacters(in: .whitespacesAndNewlines),
            createdAt: now,
            updatedAt: now
        )
        do    { try await noteRepo.createNote(note) }
        catch { errorMessage = error.localizedDescription }
    }

    func saveNote(_ note: Note) async {
        do    { try await noteRepo.saveNote(note) }
        catch { errorMessage = error.localizedDescription }
    }

    func deleteNote(id: String) async {
        do    { try await noteRepo.deleteNote(id: id) }
        catch { errorMessage = error.localizedDescription }
    }
}
