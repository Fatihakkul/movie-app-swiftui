import Foundation

protocol AuthServiceProtocol {
    func login(email: String, password: String) async throws -> AuthResponse
    func register(name: String, email: String, password: String) async throws -> AuthResponse
}

final class AuthService: AuthServiceProtocol {
    
    func login(email: String, password: String) async throws -> AuthResponse {
        let request = LoginRequest(
            email: email,
            password: password
        )
        
        return try await APIClient.shared.post(
            endpoint:apiConstants.Endpoints.login,
            body: request,
            responseType: AuthResponse.self
        )
    }
    
    func register(name: String, email: String, password: String) async throws -> AuthResponse {
        let request = RegisterRequest(
            name: name,
            email: email,
            password: password
        )
        
        return try await APIClient.shared.post(
            endpoint: apiConstants.Endpoints.register,
            body: request,
            responseType: AuthResponse.self
        )
    }
}


struct LoginRequest: Codable {
    let email: String
    let password: String
}

struct RegisterRequest: Codable {
    let name: String
    let email: String
    let password: String
}

struct AuthResponse: Codable {
    let token: String
    let user: User
}

struct User: Codable, Identifiable {
    let id: String
    let name: String
    let email: String
}
