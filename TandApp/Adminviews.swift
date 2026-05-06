//
//  Adminviews.swift
//  TandApp
//
//  Created by Alumno on 06/05/26.
//

import SwiftUI
 
// MARK: - Admin Home View
struct AdminHomeView: View {
    @EnvironmentObject var authManager: AuthManager
    @State private var showNuevaTanda = false
    @State private var tandas: [TandaCard] = [
        TandaCard(nombre: "Tanda del trabajo", responsable: "Carlos M.", turno: 4, total: 8, estado: .activa, proximoNombre: "Luis"),
        TandaCard(nombre: "Tanda familiar", responsable: "Ana P.", turno: 1, total: 8, estado: .pendiente, proximoNombre: "María")
    ]
 
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
 
                    // Tarjeta de bienvenida
                    BienvenidaCard(nombre: authManager.userProfile?.fullName ?? "Usuario")
 
                    // Estadísticas rápidas
                    HStack(spacing: 12) {
                        StatCard(icon: "🏦", valor: "\(tandas.count)", titulo: "Tandas")
                        StatCard(icon: "✅", valor: "\(tandas.filter { $0.estado == .activa }.count)", titulo: "Activas")
                        StatCard(icon: "⏳", valor: "\(tandas.filter { $0.estado == .pendiente }.count)", titulo: "Pendientes")
                    }
                    .padding(.horizontal, 20)
 
                    // Sección de tandas
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Activas")
                            .font(.system(size: 22, weight: .bold, design: .serif))
                            .foregroundColor(.primary)
                            .padding(.horizontal, 20)
 
                        if tandas.isEmpty {
                            EmptyTandasView()
                        } else {
                            ForEach(tandas) { tanda in
                                TandaCardView(tanda: tanda)
                                    .padding(.horizontal, 20)
                            }
                        }
                    }
 
                    Spacer(minLength: 100)
                }
                .padding(.top, 10)
            }
            .background(Color(.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Text("TandApp")
                        .font(.system(size: 18, weight: .bold, design: .serif))
                        .foregroundColor(Color(red: 0, green: 0.7, blue: 0.35))
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack(spacing: 16) {
                        Button(action: {}) {
                            Image(systemName: "bell")
                                .foregroundColor(.primary)
                        }
                        Button(action: {}) {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.primary)
                        }
                    }
                }
            }
            .overlay(alignment: .bottom) {
                Button(action: { showNuevaTanda = true }) {
                    HStack(spacing: 8) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 20))
                        Text("Crear tanda")
                            .font(.system(size: 17, weight: .bold, design: .serif))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        LinearGradient(
                            colors: [Color(red: 0, green: 0.8, blue: 0.4), Color(red: 0, green: 0.6, blue: 0.3)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(16)
                    .shadow(color: Color(red: 0, green: 0.7, blue: 0.3).opacity(0.4), radius: 10, x: 0, y: 4)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
            }
            .sheet(isPresented: $showNuevaTanda) {
                NuevaTandaView()
            }
        }
    }
}
 
// MARK: - Tarjeta de bienvenida
struct BienvenidaCard: View {
    let nombre: String
    @State private var animCircle = false
 
    var body: some View {
        ZStack {
            // Fondo degradado verde
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        colors: [Color(red: 0, green: 0.75, blue: 0.4), Color(red: 0, green: 0.55, blue: 0.3)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
 
            // Círculos decorativos
            Circle()
                .fill(Color.white.opacity(0.1))
                .frame(width: 120, height: 120)
                .offset(x: 100, y: -30)
                .scaleEffect(animCircle ? 1.1 : 1.0)
 
            Circle()
                .fill(Color.white.opacity(0.08))
                .frame(width: 80, height: 80)
                .offset(x: 120, y: 30)
 
            Circle()
                .fill(Color.white.opacity(0.06))
                .frame(width: 60, height: 60)
                .offset(x: -110, y: 30)
 
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Hola,")
                        .font(.system(size: 18, weight: .medium, design: .serif))
                        .foregroundColor(.white.opacity(0.85))
 
                    Text(nombre.components(separatedBy: " ").first ?? nombre)
                        .font(.system(size: 32, weight: .bold, design: .serif))
                        .foregroundColor(.white)
 
                    Text("Administrador")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.white.opacity(0.7))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(20)
                }
                Spacer()
 
                // Avatar inicial
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.2))
                        .frame(width: 60, height: 60)
                    Text(String(nombre.prefix(1)).uppercased())
                        .font(.system(size: 26, weight: .bold, design: .serif))
                        .foregroundColor(.white)
                }
            }
            .padding(24)
        }
        .frame(height: 140)
        .padding(.horizontal, 20)
        .onAppear {
            withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                animCircle = true
            }
        }
    }
}
 
// MARK: - Stat Card
struct StatCard: View {
    let icon: String
    let valor: String
    let titulo: String
 
    var body: some View {
        VStack(spacing: 6) {
            Text(icon)
                .font(.system(size: 24))
            Text(valor)
                .font(.system(size: 22, weight: .bold, design: .serif))
                .foregroundColor(.primary)
            Text(titulo)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}
 
// MARK: - Tanda Card View
struct TandaCardView: View {
    let tanda: TandaCard
 
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(tanda.nombre)
                        .font(.system(size: 16, weight: .bold, design: .serif))
                        .foregroundColor(.primary)
                    Text("# \(tanda.responsable)")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }
                Spacer()
                EstadoBadge(estado: tanda.estado)
            }
 
            // Barra de progreso
            VStack(alignment: .leading, spacing: 4) {
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color(.systemGray5))
                            .frame(height: 8)
                        RoundedRectangle(cornerRadius: 4)
                            .fill(
                                LinearGradient(
                                    colors: tanda.estado == .activa
                                        ? [Color(red: 0, green: 0.8, blue: 0.4), Color(red: 0, green: 0.6, blue: 0.3)]
                                        : [Color.orange, Color.yellow],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: geo.size.width * CGFloat(tanda.turno) / CGFloat(tanda.total), height: 8)
                    }
                }
                .frame(height: 8)
 
                Text("Turno \(tanda.turno)/\(tanda.total) · \"\(tanda.proximoNombre)\" recibe pronto")
                    .font(.system(size: 12))
                    .foregroundColor(.secondary)
            }
        }
        .padding(16)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}
 
// MARK: - Estado Badge
struct EstadoBadge: View {
    let estado: EstadoTanda
 
    var body: some View {
        Text(estado.rawValue)
            .font(.system(size: 12, weight: .semibold))
            .foregroundColor(estado == .activa ? Color(red: 0, green: 0.5, blue: 0.2) : .orange)
            .padding(.horizontal, 12)
            .padding(.vertical, 5)
            .background(
                estado == .activa
                    ? Color(red: 0, green: 0.8, blue: 0.4).opacity(0.15)
                    : Color.orange.opacity(0.15)
            )
            .cornerRadius(20)
    }
}
 
// MARK: - Empty State
struct EmptyTandasView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("🏦")
                .font(.system(size: 50))
            Text("Aún no tienes tandas")
                .font(.system(size: 18, weight: .bold, design: .serif))
                .foregroundColor(.primary)
            Text("Crea tu primera tanda y comienza a organizar los turnos.")
                .font(.system(size: 14))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(40)
        .frame(maxWidth: .infinity)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .padding(.horizontal, 20)
    }
}
 
// MARK: - Nueva Tanda View
struct NuevaTandaView: View {
    @Environment(\.dismiss) var dismiss
    @State private var nombre = ""
    @State private var monto = ""
    @State private var numParticipantes = ""
    @State private var frecuencia = "Mensual"
    @State private var fechaInicio = Date()
    @State private var multa = ""
    @State private var codigoGenerado = ""
    @State private var mostrarCodigo = false
 
    let frecuencias = ["Semanal", "Quincenal", "Mensual"]
 
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
 
                    // Header
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Información básica")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.secondary)
                            .textCase(.uppercase)
                            .tracking(1)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
 
                    // Campos del formulario
                    VStack(spacing: 0) {
                        FormField(icon: "tag", titulo: "Nombre de la tanda", placeholder: "Ej: Tanda del trabajo", texto: $nombre)
                        Divider().padding(.leading, 56)
                        FormFieldNumerico(icon: "dollarsign.circle", titulo: "Monto por turno ($)", placeholder: "Ej: 500", texto: $monto)
                        Divider().padding(.leading, 56)
                        FormFieldNumerico(icon: "person.2", titulo: "Número de participantes", placeholder: "Ej: 8", texto: $numParticipantes)
                    }
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.04), radius: 8, x: 0, y: 2)
                    .padding(.horizontal, 20)
 
                    // Frecuencia
                    VStack(spacing: 0) {
                        HStack {
                            Image(systemName: "calendar")
                                .foregroundColor(Color(red: 0, green: 0.7, blue: 0.35))
                                .frame(width: 36)
                            Text("Frecuencia")
                                .font(.system(size: 15, design: .serif))
                            Spacer()
                            Picker("", selection: $frecuencia) {
                                ForEach(frecuencias, id: \.self) { f in
                                    Text(f).tag(f)
                                }
                            }
                            .pickerStyle(.menu)
                            .tint(Color(red: 0, green: 0.7, blue: 0.35))
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
 
                        Divider().padding(.leading, 56)
 
                        // Fecha de inicio
                        HStack {
                            Image(systemName: "clock")
                                .foregroundColor(Color(red: 0, green: 0.7, blue: 0.35))
                                .frame(width: 36)
                            Text("Fecha de inicio")
                                .font(.system(size: 15, design: .serif))
                            Spacer()
                            DatePicker("", selection: $fechaInicio, displayedComponents: .date)
                                .tint(Color(red: 0, green: 0.7, blue: 0.35))
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                    }
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.04), radius: 8, x: 0, y: 2)
                    .padding(.horizontal, 20)
 
                    // Penalización
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Penalización")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.secondary)
                            .textCase(.uppercase)
                            .tracking(1)
                            .padding(.horizontal, 20)
 
                        HStack {
                            Image(systemName: "exclamationmark.triangle")
                                .foregroundColor(.orange)
                                .frame(width: 36)
                            Text("Multa por impago (%)")
                                .font(.system(size: 15, design: .serif))
                            Spacer()
                            TextField("Ej: 10", text: $multa)
                                .multilineTextAlignment(.trailing)
                                .keyboardType(.numberPad)
                                .frame(width: 80)
                                .foregroundColor(.primary)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                        .background(Color(.systemBackground))
                        .cornerRadius(16)
                        .shadow(color: .black.opacity(0.04), radius: 8, x: 0, y: 2)
                        .padding(.horizontal, 20)
                    }
 
                    // Código generado
                    if mostrarCodigo {
                        VStack(spacing: 10) {
                            Text("Código para unirse")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.secondary)
                            Text(codigoGenerado)
                                .font(.system(size: 32, weight: .bold, design: .monospaced))
                                .foregroundColor(Color(red: 0, green: 0.6, blue: 0.3))
                                .tracking(8)
                            Text("Comparte este código con los participantes")
                                .font(.system(size: 12))
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(20)
                        .background(Color(red: 0, green: 0.8, blue: 0.4).opacity(0.1))
                        .cornerRadius(16)
                        .padding(.horizontal, 20)
                    }
 
                    // Botón crear
                    Button(action: crearTanda) {
                        HStack(spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                            Text("Crear y obtener código")
                                .font(.system(size: 17, weight: .bold, design: .serif))
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(
                            LinearGradient(
                                colors: [Color(red: 0, green: 0.8, blue: 0.4), Color(red: 0, green: 0.6, blue: 0.3)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(16)
                        .shadow(color: Color(red: 0, green: 0.7, blue: 0.3).opacity(0.4), radius: 10, x: 0, y: 4)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 30)
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Nueva tanda")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        HStack(spacing: 4) {
                            Image(systemName: "arrow.left")
                            Text("Volver")
                        }
                        .foregroundColor(Color(red: 0, green: 0.7, blue: 0.35))
                    }
                }
            }
        }
    }
 
    func crearTanda() {
        let letras = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
        codigoGenerado = String((0..<6).map { _ in letras.randomElement()! })
        withAnimation { mostrarCodigo = true }
    }
}
 
// MARK: - Form Helpers
struct FormField: View {
    let icon: String
    let titulo: String
    let placeholder: String
    @Binding var texto: String
 
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(Color(red: 0, green: 0.7, blue: 0.35))
                .frame(width: 36)
            TextField(placeholder, text: $texto)
                .font(.system(size: 15, design: .serif))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}
 
struct FormFieldNumerico: View {
    let icon: String
    let titulo: String
    let placeholder: String
    @Binding var texto: String
 
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(Color(red: 0, green: 0.7, blue: 0.35))
                .frame(width: 36)
            TextField(placeholder, text: $texto)
                .font(.system(size: 15, design: .serif))
                .keyboardType(.numberPad)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}
 
// MARK: - Modelos
struct TandaCard: Identifiable {
    let id = UUID()
    let nombre: String
    let responsable: String
    let turno: Int
    let total: Int
    let estado: EstadoTanda
    let proximoNombre: String
}
 
enum EstadoTanda: String {
    case activa = "Activa"
    case pendiente = "Pendiente"
}
