import SwiftUI

// Extensión para Liquid Glass con respaldo en iOS 17-18
extension View {
    @ViewBuilder func vidrio(in forma: some Shape = Capsule()) -> some View {
        if #available(iOS 26, *) {
            self.glassEffect(.regular, in: forma)
        } else {
            self.background(.ultraThinMaterial, in: forma)
        }
    }
}

struct InicioView: View {
    @State private var mostrarMas = false
    @Namespace private var ns

    var body: some View {
        ZStack {
            // Contenido de fondo (imagen, lista, etc.)
            Color(.systemBackground)
                .ignoresSafeArea()

            if #available(iOS 26, *) {
                VStack(spacing: 24) {
                    Text("Mi App")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.primary)

                    Text("Ejemplo con Liquid Glass real")
                        .font(.body)
                        .foregroundStyle(.secondary)

                    // Botones de vidrio agrupados (solo iOS 26+)
                    GlassEffectContainer(spacing: 16) {
                        HStack(spacing: 16) {
                            Button { } label: {
                                Image(systemName: "pencil")
                                    .font(.title2)
                                    .frame(width: 52, height: 52)
                            }
                            .buttonStyle(.glass)
                            .glassEffectID("editar", in: ns)

                            if mostrarMas {
                                Button { } label: {
                                    Image(systemName: "trash")
                                        .font(.title2)
                                        .frame(width: 52, height: 52)
                                }
                                .buttonStyle(.glass)
                                .glassEffectID("borrar", in: ns)
                            }

                            Button { mostrarMas.toggle() } label: {
                                Image(systemName: mostrarMas ? "minus" : "plus")
                                    .font(.title2)
                                    .frame(width: 52, height: 52)
                            }
                            .buttonStyle(.glassProminent)
                            .glassEffectID("mas", in: ns)
                        }
                    }

                    // Botón personalizado con vidrio (solo iOS 26+)
                    Button("Pedir") { }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .vidrio()
                        .foregroundStyle(.tint)

                    Spacer()
                }
                .padding()
            } else {
                // Respaldo para iOS 17-18 (sin Liquid Glass)
                VStack(spacing: 24) {
                    Text("Mi App")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.primary)

                    Text("Ejemplo con Liquid Glass real")
                        .font(.body)
                        .foregroundStyle(.secondary)

                    // Botones agrupados con material translúcido (respaldo)
                    HStack(spacing: 16) {
                        Button { } label: {
                            Image(systemName: "pencil")
                                .font(.title2)
                                .frame(width: 52, height: 52)
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)

                        if mostrarMas {
                            Button { } label: {
                                Image(systemName: "trash")
                                    .font(.title2)
                                    .frame(width: 52, height: 52)
                            }
                            .buttonStyle(.borderedProminent)
                            .controlSize(.large)
                        }

                        Button { mostrarMas.toggle() } label: {
                            Image(systemName: mostrarMas ? "minus" : "plus")
                                .font(.title2)
                                .frame(width: 52, height: 52)
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                    }

                    // Botón personalizado con respaldo de vidrio (material)
                    Button("Pedir") { }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .vidrio()
                        .foregroundStyle(.tint)

                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    InicioView()
}