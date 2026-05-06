//
//  AuthManager.swift
//  TandApp
//

import Foundation
import Supabase

@MainActor
class AuthManager: ObservableObject {
    @Published var isAuthenticated = false
    @Published var currentUser: User?
    @Published var userProfile: Profile?
    @Published var errorMessage: String?
    @Published var isLoading = false
    
    private let client = SupabaseManager.shared.client
    
    // MARK: - Registro
    func signUp(email: String, password: String, fullName: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            // 1. Crear usuario en Auth de Supabase
            let response = try await client.auth.signUp(
                email: email,
                password: password
            )
            
            let user = response.user
            
            // 2. Insertar perfil en la tabla profiles
            try await client
                .from("profiles")
                .insert([
                    "id": user.id.uuidString,
                    "full_name": fullName,
                    "role": "participante" // Por defecto
                ])
                .execute()
            
            // 3. Guardar sesión localmente
            self.currentUser = user
            self.isAuthenticated = true
            await fetchProfile(userId: user.id)
            
        } catch {
            errorMessage = "Error al registrarse: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    // MARK: - Inicio de Sesión
    func signIn(email: String, password: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            let session = try await client.auth.signIn(
                email: email,
                password: password
            )
            
            self.currentUser = session.user
            self.isAuthenticated = true
            await fetchProfile(userId: session.user.id)
            
        } catch {
            errorMessage = "Error al iniciar sesión: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    // MARK: - Cerrar Sesión
    func signOut() async {
        do {
            try await client.auth.signOut()
            self.isAuthenticated = false
            self.currentUser = nil
            self.userProfile = nil
        } catch {
            errorMessage = "Error al cerrar sesión: \(error.localizedDescription)"
        }
    }
    
    // MARK: - Obtener Perfil
    func fetchProfile(userId: UUID) async {
        do {
            let profiles: [Profile] = try await client
                .from("profiles")
                .select("*")
                .eq("id", value: userId.uuidString)
                .execute()
                .value
            
            self.userProfile = profiles.first
        } catch {
            print("Error fetching profile: \(error)")
        }
    }
}

// MARK: - Modelos
struct Profile: Codable, Identifiable {
    let id: UUID
    let fullName: String?
    let avatarUrl: String?
    let role: String
    let createdAt: Date
    
    enum CodingKeys: String, CodingKey {
        case id
        case fullName = "full_name"
        case avatarUrl = "avatar_url"
        case role
        case createdAt = "created_at"
    }
}
