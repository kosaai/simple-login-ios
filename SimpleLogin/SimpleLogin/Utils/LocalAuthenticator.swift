//
//  LocalAuthenticator.swift
//  SimpleLogin
//
//  Created by Nhon Nguyen on 22/02/2022.
//

import LocalAuthentication
import SwiftUI

final class LocalAuthenticator: ObservableObject {
    @Published private(set) var biometryType: LABiometryType = .none
    @Published private(set) var isBiometricallyAuthenticating = false
    @AppStorage(kBiometricAuthEnabled) var biometricAuthEnabled = false {
        didSet {
            biometricallyAuthenticate()
        }
    }
    @Published var message: String?
    @Published var error: Error?

    init() {
        let localAuthenticationContext = LAContext()
        if localAuthenticationContext.canEvaluatePolicy(.deviceOwnerAuthentication, error: nil) {
            biometryType = localAuthenticationContext.biometryType
        }
    }

    private func biometricallyAuthenticate() {
        guard !isBiometricallyAuthenticating else { return }
        isBiometricallyAuthenticating = true
        let context = LAContext()
        context.localizedFallbackTitle = "أو استخدم رمز الدخول"
        let reason = biometricAuthEnabled ?
        "يرجى المصادقة لتفعيل \(biometryType.description)" :
        "يرجى المصادقة لتعطيل \(biometryType.description)"
        context.evaluatePolicy(.deviceOwnerAuthentication,
                               localizedReason: reason) { [weak self] success, error in
            guard let self = self else { return }
            DispatchQueue.main.async {
                defer {
                    self.isBiometricallyAuthenticating = false
                }
                if success {
                    self.message = self.biometricAuthEnabled ?
                    "تم تفعيل \(self.biometryType.description)" :
                    "تم تعطيل \(self.biometryType.description)"
                    return
                }

                self.error = error
                self.biometricAuthEnabled.toggle()
            }
        }
    }
}

extension LABiometryType: CustomStringConvertible {
    public var description: String {
        switch self {
        case .none: return "المصادقة الحيوية غير مدعومة"
        case .touchID: return "بصمة الإصبع"
        case .faceID: return "بصمة الوجه"
        @unknown default: return "نوع المصادقة الحيوية غير معروف"
        }
    }

    var systemImageName: String {
        switch self {
        case .touchID: return "touchid"
        case .faceID: return "faceid"
        default: return ""
        }
    }
}
