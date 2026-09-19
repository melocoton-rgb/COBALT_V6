import Foundation
import SwiftUI

/// Controla el estado de aceptación de los Términos y Condiciones.
@MainActor
public final class TermsStore: ObservableObject {
    /// Versión actual de los términos. Cambia este número para forzar una nueva aceptación.
    public static let currentTermsVersion: Int = 1
    
    private let termsVersionKey = "cobalt_accepted_terms_version"
    private let termsDateKey = "cobalt_accepted_terms_date"
    
    @Published public var hasAcceptedCurrentTerms: Bool
    
    public init() {
        let acceptedVersion = UserDefaults.standard.integer(forKey: termsVersionKey)
        self.hasAcceptedCurrentTerms = acceptedVersion >= Self.currentTermsVersion
    }
    
    /// Registra la aceptación de la versión actual.
    public func acceptTerms() {
        UserDefaults.standard.set(Self.currentTermsVersion, forKey: termsVersionKey)
        UserDefaults.standard.set(Date().timeIntervalSince1970, forKey: termsDateKey)
        self.hasAcceptedCurrentTerms = true
    }
}
