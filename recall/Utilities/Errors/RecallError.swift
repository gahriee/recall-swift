import Foundation

enum RecallError: LocalizedError {
    case userNotFound
    case invalidCredentials
    case unknown(Error)
    case custom(String)
    
    var errorDescription: String? {
        switch self {
        case .userNotFound:
            return "User account could not be found."
        case .invalidCredentials:
            return "Invalid email or password. Please try again."
        case .unknown(let error):
            return error.localizedDescription
        case .custom(let message):
            return message
        }
    }
}
