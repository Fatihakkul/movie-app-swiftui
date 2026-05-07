import Foundation
import Combine


@MainActor
final class LoginViewModel: ObservableObject {
    
    @Published var email: String = ""
    @Published var password: String = ""
    
    @Published private(set) var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let authService: AuthServiceProtocol
    
    init(authService: AuthServiceProtocol = AuthService()) {
        self.authService = authService
    }
    
    var isFormValid: Bool {
        !email.isEmpty &&
        !password.isEmpty &&
        email.contains("@")
    }
    
    func login() async -> AuthResponse? {
        guard isFormValid else {
            errorMessage = "Please enter a valid email and password."
            return nil
        }
        
        isLoading = true
        errorMessage = nil
        
        do {
            let response = try await authService.login(
                email: email,
                password: password
            )
            
            isLoading = false
            return response
            
        } catch {
            isLoading = false
            errorMessage = error.localizedDescription
            return nil
        }
    }
}
