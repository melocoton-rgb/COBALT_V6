import SwiftUI

public struct TermsView: View {
    @ObservedObject var store: TermsStore
    var isReviewMode: Bool = false
    
    @State private var hasReadAndAccepted: Bool = false
    @State private var showRejectionAlert: Bool = false
    
    public init(store: TermsStore, isReviewMode: Bool = false) {
        self.store = store
        self.isReviewMode = isReviewMode
    }
    
    public var body: some View {
        ZStack {
            // Fondo oscuro para mantener el estilo
            Color(UIColor.systemBackground).ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header (Logo y Título)
                VStack(spacing: 16) {
                    AppLogo() // Utiliza el logo existente
                        .frame(width: 80, height: 80)
                        .padding(.top, 40)
                    
                    Text("Condiciones de uso")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("Lee esta información antes de continuar a COBALT.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.bottom, 30)
                
                // Contenido Scrolleable
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Uso responsable")
                                .font(.headline)
                                .foregroundColor(AppTheme.accent)
                            
                            Text("COBALT está diseñado para ofrecer una experiencia cuidada, sencilla y profesional. Al aceptar, te comprometes a usarlo bajo tu responsabilidad, sin abusos y respetando las normas del juego. Enyell Tools y Alex Lands no garantizan ausencia de baneos o restricciones, incluso siguiendo las recomendaciones de uso.")
                                .font(.body)
                                .foregroundStyle(.primary)
                                .lineSpacing(4)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Aceptación")
                                .font(.headline)
                                .foregroundColor(AppTheme.accent)
                            
                            Text("Al marcar la casilla y pulsar 'Aceptar y continuar', confirmas que has leído estas condiciones, comprendes los riesgos descritos y aceptas continuar.")
                                .font(.body)
                                .foregroundStyle(.primary)
                                .lineSpacing(4)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 20)
                }
                
                // Área de acciones (oculta en modo revisión)
                if !isReviewMode {
                    VStack(spacing: 20) {
                        Divider()
                        
                        // Casilla de verificación
                        Button(action: {
                            hasReadAndAccepted.toggle()
                        }) {
                            HStack(alignment: .top, spacing: 12) {
                                Image(systemName: hasReadAndAccepted ? "checkmark.square.fill" : "square")
                                    .foregroundColor(hasReadAndAccepted ? AppTheme.accent : .secondary)
                                    .font(.title3)
                                
                                Text("He leído y acepto las condiciones de uso y comprendo los riesgos indicados.")
                                    .font(.callout)
                                    .foregroundColor(.primary)
                                    .multilineTextAlignment(.leading)
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                        .padding(.horizontal, 24)
                        
                        // Botones
                        VStack(spacing: 12) {
                            Button(action: {
                                store.acceptTerms()
                            }) {
                                Text("Aceptar y continuar")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 16)
                                    .background(hasReadAndAccepted ? AppTheme.accent : Color.secondary.opacity(0.3))
                                    .cornerRadius(12)
                            }
                            .disabled(!hasReadAndAccepted)
                            
                            Button(action: {
                                showRejectionAlert = true
                            }) {
                                Text("No acepto")
                                    .font(.headline)
                                    .foregroundColor(.secondary)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 16)
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.bottom, 30)
                    }
                    .background(Color(UIColor.secondarySystemBackground).ignoresSafeArea(edges: .bottom))
                }
            }
        }
        .alert("Atención", isPresented: $showRejectionAlert) {
            Button("Entendido", role: .cancel) { }
        } message: {
            Text("Para continuar a COBALT debes aceptar las condiciones. Puedes volver a revisarlas cuando quieras.")
        }
        .interactiveDismissDisabled() // Evitar gestos de cierre (swipe down en sheets)
    }
}
