import FirebaseAuth
import FirebaseFirestore

final class AuthRepository: AuthRepositoryProtocol {
    private let auth = Auth.auth()
    private let db   = Firestore.firestore()

    var currentUser: RecallUser? {
        guard let user = auth.currentUser else { return nil }
        return RecallUser(id: user.uid, email: user.email ?? "")
    }

    func register(email: String, password: String) async throws -> RecallUser {
        let result = try await auth.createUser(withEmail: email, password: password)
        let user   = RecallUser(id: result.user.uid, email: email)!
        try await db.collection(Constants.users).document(user.id).setData(user.toMap)
        return user
    }

    func login(email: String, password: String) async throws -> RecallUser {
        let result = try await auth.signIn(withEmail: email, password: password)
        let snap   = try await db.collection(Constants.users).document(result.user.uid).getDocument()
        guard let data = snap.data(), let user = RecallUser(document: data, id: snap.documentID) else {
            throw RecallError.userNotFound
        }
        return user
    }

    func signOut() throws {
        try auth.signOut()
    }

    func observeAuthState(onChange: @escaping (RecallUser?) -> Void) {
        auth.addStateDidChangeListener { [weak self] _, firebaseUser in
            guard let self = self, let firebaseUser = firebaseUser else { onChange(nil); return }
            Task {
                let snap = try? await self.db.collection(Constants.users)
                                             .document(firebaseUser.uid).getDocument()
                let user = snap.flatMap { RecallUser(document: $0.data() ?? [:], id: $0.documentID) }
                await MainActor.run { onChange(user) }
            }
        }
    }
}
