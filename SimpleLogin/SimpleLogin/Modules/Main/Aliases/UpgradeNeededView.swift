//
//  UpgradeNeededView.swift
//  SimpleLogin
//
//  Created by Nhon Nguyen on 29/03/2022.
//

import SwiftUI

struct UpgradeNeededView: View {
    @State private var showingAlert = false
    let onOk: (() -> Void)?
    let onOpenMyAccount: (() -> Void)?

    var body: some View {
        VStack(spacing: 20) {
            Spacer()

            Image("LogoWithoutName")
                .resizable()
                .scaledToFit()
                .frame(width: min(200, UIScreen.main.minLength / 3))

            // swiftlint:disable:next line_length
            Text("بلغت الحد الأقصى للعناوين المجانية. رقِّ حسابك للوصول إلى جميع الميزات.")
                .fixedSize(horizontal: false, vertical: true)
                .multilineTextAlignment(.center)

            VStack(alignment: .leading, spacing: 6) {
                ForEach(kPremiumCapacities) {
                    CapacityView(capacity: $0, checkmarkColor: .slPurple)
                }
                Text("وجميع الميزات القادمة.")
            }

            Spacer()

            PrimaryButton(title: "الترقية الآن") {
                if Bundle.main.bundleURL.pathExtension == "appex" {
                    showingAlert = true
                } else {
                    onOpenMyAccount?()
                }
            }
        }
        .padding()
        .alert(isPresented: $showingAlert) {
            Alert(title: Text("الترقية الآن"),
                  message: Text("افتح التطبيق ← حسابي ← ترقية"),
                  dismissButton: .default(Text("حسنًا")) { onOk?() })
        }
        .onAppear {
            UIView.appearance(whenContainedInInstancesOf:
                                [UIAlertController.self]).tintColor = .slPurple
        }
    }
}

private let kPremiumCapacities: [Capacity] = [
    .unlimitedAliases,
    .unlimitedMailboxes,
    .unlimitedDomains,
    .catchAllDomain,
    .fiveSubdomains,
    .fiftyDirectories,
    .pgp
]
