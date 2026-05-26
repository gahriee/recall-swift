import Foundation

protocol AuthRepositoryProtocol {
    var currentUser: RecallUser? { get }
    func register(email: String, password: String) async throws -> RecallUser
    func login(email: String, password: String) async throws -> RecallUser
    func signOut() throws
    func observeAuthState(onChange: @escaping (RecallUser?) -> Void)
}
