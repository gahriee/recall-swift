import Foundation

struct RecallUser: Identifiable, Equatable {
    let id: String
    let email: String

    init(id: String, email: String) {
        self.id = id
        self.email = email
    }

    init?(document: [String: Any], id: String) {
        guard let email = document["email"] as? String else { return nil }
        self.id    = id
        self.email = email
    }

    var toMap: [String: Any] { ["email": email] }
}
