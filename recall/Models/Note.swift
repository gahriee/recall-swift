import Foundation
import FirebaseFirestore

struct Note: Identifiable, Equatable {
    let id: String
    let userID: String
    var title: String
    var body: String
    let createdAt: Date
    var updatedAt: Date

    init(
        id: String = UUID().uuidString,
        userID: String,
        title: String,
        body: String,
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.id        = id
        self.userID    = userID
        self.title     = title
        self.body      = body
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }

    init?(document: [String: Any], id: String) {
        guard
            let userID    = document["userID"]    as? String,
            let title     = document["title"]     as? String,
            let body      = document["body"]      as? String,
            let createdAt = document["createdAt"] as? Timestamp,
            let updatedAt = document["updatedAt"] as? Timestamp
        else { return nil }

        self.id        = id
        self.userID    = userID
        self.title     = title
        self.body      = body
        self.createdAt = createdAt.dateValue()
        self.updatedAt = updatedAt.dateValue()
    }

    var toMap: [String: Any] {
        [
            "userID":    userID,
            "title":     title,
            "body":      body,
            "createdAt": Timestamp(date: createdAt),
            "updatedAt": Timestamp(date: updatedAt),
        ]
    }

    func copyWith(title: String? = nil, body: String? = nil) -> Note {
        Note(
            id:        id,
            userID:    userID,
            title:     title     ?? self.title,
            body:      body      ?? self.body,
            createdAt: createdAt,
            updatedAt: Date()
        )
    }
}
