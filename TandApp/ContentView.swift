//
//  ContentView.swift
//  TandApp
//
//  Created by Alumno on 25/03/26.
//

import SwiftUI
 
struct ContentView: View {
    @EnvironmentObject var authManager: AuthManager
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Spacer()
                Text("Bienvenido a\nTandApp")
                    .font(.system(size: 40, weight: .bold, design: .serif))
                    .foregroundColor(Color(red:0, green: 0.7, blue: 0.3))
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
               
                ZStack {
                    Circle()
                        .stroke(Color.gray.opacity(0.1), lineWidth: 2)
                        .frame(width: 280, height: 280)
                    
                    Image("TandApp")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 320, height: 320)
                }
                .padding(.vertical, 40)
 
                VStack(spacing: 20) {
                    NavigationLink(destination: InicioSesionView()) {
                        Text("Iniciar sesión")
                            .font(.system(size: 22, weight: .bold, design: .serif))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(Color(red: 0, green: 0.8, blue: 0.4))
                            .foregroundColor(.white)
                            .cornerRadius(15)
                    }
 
                    NavigationLink(destination: RegistroView()) {
                        Text("Registrarse")
                            .font(.system(size: 20, weight: .bold, design: .serif))
                            .foregroundColor(Color(red: 0, green: 0.3, blue: 0.7))
                            .underline()
                    }
                }
                .padding(.horizontal, 40)
 
                Spacer()
            }
            .background(Color.white.ignoresSafeArea())
        }
    }
}
 
// MARK: - Vista de inicio de sesión
struct InicioSesionView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var authManager: AuthManager
    
    @State private var usuario: String = ""
    @State private var contrasena: String = ""
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
 
            Text("Inicio de sesión")
                .font(.system(size: 38, weight: .bold, design: .serif))
                .foregroundColor(Color(red: 0, green: 0.75, blue: 0.35))
                .padding(.bottom, 50)
 
            if let error = authManager.errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .font(.caption)
                    .padding(.horizontal, 45)
                    .padding(.bottom, 10)
            }
 
            VStack(spacing: 15) {
                Text("CORREO ELECTRÓNICO")
                    .font(.system(size: 14, weight: .bold, design: .serif))
                    .foregroundColor(.gray)
                    .tracking(3)
 
                TextField("", text: $usuario)
                    .multilineTextAlignment(.center)
                    .padding()
                    .frame(height: 55)
                    .background(Color(white: 0.94))
                    .cornerRadius(10)
                    .font(.system(size: 18, design: .serif))
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                    .foregroundColor(.gray)
            }
            .padding(.horizontal, 45)
            .padding(.bottom, 40)
 
            VStack(spacing: 15) {
                Text("CONTRASEÑA")
                    .font(.system(size: 14, weight: .bold, design: .serif))
                    .foregroundColor(.gray)
                    .tracking(4)
 
                SecureField("", text: $contrasena)
                    .multilineTextAlignment(.center)
                    .padding()
                    .frame(height: 55)
                    .background(Color(white: 0.94))
                    .cornerRadius(10)
                    .foregroundColor(.gray)
            }
            .padding(.horizontal, 45)
            .padding(.bottom, 60)
 
            Button(action: {
                Task {
                    await authManager.signIn(email: usuario, password: contrasena)
                }
            }) {
                if authManager.isLoading {
                    ProgressView()
                        .tint(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 75)
                        .background(Color(red: 0, green: 0.8, blue: 0.4)
                            .cornerRadius(15))
                } else {
                    Text("Entrar")
                        .font(.system(size: 26, weight: .bold, design: .serif))
                        .foregroundColor(Color(white: 0.2))
                        .frame(maxWidth: .infinity)
                        .frame(height: 75)
                        .background(Color(red: 0, green: 0.8, blue: 0.4)
                        .cornerRadius(15))
                        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 5)
                }
            }
            .padding(.horizontal, 45)
            .disabled(authManager.isLoading)
 
            Spacer()
            Spacer()
        }
        .background(Color.white.ignoresSafeArea())
        .navigationDestination(isPresented: $authManager.isAuthenticated) {
            RoleadView()
        }
    }
}
 
// MARK: - Vista de registro
struct RegistroView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var authManager: AuthManager
    
    @State private var nombre: String = ""
    @State private var correo: String = ""
    @State private var contrasena: String = ""
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
            
            VStack(spacing: 15) {
                Text("Crea una nueva\ncuenta")
                    .font(.system(size: 32, weight: .bold, design: .serif))
                    .foregroundColor(Color(red: 0, green: 0.75, blue: 0.35))
                    .multilineTextAlignment(.center)
                
                Text("¿Ya te registraste? Inicia sesión aquí.")
                    .font(.system(size: 16, design: .serif))
                    .foregroundColor(.gray)
            }
            .padding(.bottom, 40)
            
            if let error = authManager.errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .font(.caption)
                    .padding(.horizontal, 45)
                    .padding(.bottom, 10)
            }
            
            VStack(spacing: 12) {
                Text("NOMBRE")
                    .font(.system(size: 13, weight: .bold, design: .serif))
                    .foregroundColor(.gray)
                    .tracking(3)
                
                TextField("", text: $nombre)
                    .multilineTextAlignment(.center)
                    .padding()
                    .frame(height: 50)
                    .background(Color(white: 0.94))
                    .cornerRadius(8)
                    .font(.system(size: 17, design: .serif))
            }
            .padding(.horizontal, 45)
            .padding(.bottom, 25)
            
            VStack(spacing: 12) {
                Text("CORREO ELECTRÓNICO")
                    .font(.system(size: 13, weight: .bold, design: .serif))
                    .foregroundColor(.gray)
                    .tracking(3)
                
                TextField("", text: $correo)
                    .multilineTextAlignment(.center)
                    .padding()
                    .frame(height: 50)
                    .background(Color(white: 0.94))
                    .cornerRadius(8)
                    .font(.system(size: 17, design: .serif))
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
            }
            .padding(.horizontal, 45)
            .padding(.bottom, 25)
            
            VStack(spacing: 12) {
                Text("CONTRASEÑA")
                    .font(.system(size: 13, weight: .bold, design: .serif))
                    .foregroundColor(.gray)
                    .tracking(3)
                
                SecureField("", text: $contrasena)
                    .multilineTextAlignment(.center)
                    .padding()
                    .frame(height: 50)
                    .background(Color(white: 0.94))
                    .cornerRadius(8)
            }
            .padding(.horizontal, 45)
            .padding(.bottom, 50)
            
            Button(action: {
                Task {
                    await authManager.signUp(
                        email: correo,
                        password: contrasena,
                        fullName: nombre
                    )
                }
            }) {
                if authManager.isLoading {
                    ProgressView()
                        .tint(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 70)
                        .background(Color(red: 0, green: 0.8, blue: 0.4)
                            .cornerRadius(15))
                } else {
                    Text("Regístrate")
                        .font(.system(size: 24, weight: .bold, design: .serif))
                        .foregroundColor(Color(white: 0.2))
                        .frame(maxWidth: .infinity)
                        .frame(height: 70)
                        .background(Color(red: 0, green: 0.8, blue: 0.4)
                            .cornerRadius(15))
                        .cornerRadius(12)
                }
            }
            .padding(.horizontal, 45)
            .disabled(authManager.isLoading)
            
            Spacer()
        }
        .background(Color.white.ignoresSafeArea())
        .navigationDestination(isPresented: $authManager.isAuthenticated) {
            RoleadView()
        }
    }
}
 
// MARK: - Vista de selección de rol
struct RoleadView: View {
    @EnvironmentObject var authManager: AuthManager
    
    var body: some View {
        VStack(spacing: 24) {
 
            Spacer()
 
            Text("¿Como desea entrar?")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.green)
 
            Text("Selecciona tu rol para continuar")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            if let profile = authManager.userProfile {
                Text("Bienvenido/a, \(profile.fullName ?? "Usuario")")
                    .font(.headline)
                    .foregroundColor(.teal)
            }
 
            // Tarjeta Administrador → navega a AdminHomeView
            NavigationLink(destination: AdminHomeView()) {
                VStack(spacing: 12) {
                    Text("Administrador")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
 
                    Image("admin1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Color.teal, lineWidth: 2))
                    
                    Text("Gestiona la tanda, controla pagos y participantes")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.teal, lineWidth: 2)
                )
            }
            .buttonStyle(.plain)
 
            // Tarjeta Participante (por conectar)
            Button {
                print("Entrando como Participante")
            } label: {
                VStack(spacing: 12) {
                    Text("Participante")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
 
                    Image("participantes1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Color.teal, lineWidth: 2))
 
                    Text("Ve tu situación, paga y sube tus comprobantes")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.teal, lineWidth: 2)
                )
            }
            .buttonStyle(.plain)
 
            Spacer()
            
            Button(action: {
                Task {
                    await authManager.signOut()
                }
            }) {
                Text("Cerrar sesión")
                    .font(.subheadline)
                    .foregroundColor(.red)
                    .underline()
            }
            .padding(.bottom, 20)
        }
        .padding(.horizontal, 24)
        .navigationBarBackButtonHidden(true)
    }
}
 
#Preview {
    ContentView()
        .environmentObject(AuthManager())
}
