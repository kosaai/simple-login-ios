//
//  PrimaryButton.swift
//  SimpleLogin
//
//  Created by Nhon Nguyen on 20/02/2022.
//

import SwiftUI

struct PrimaryButton: View {
    let title: String
    let action: () async -> Void

    @ViewBuilder
    var body: some View {
#if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            Button(action: performAction) {
                Text(title)
                    .font(.headline.weight(.bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.glassProminent)
            .tint(Color(.afoqButtonFill))
        } else {
            fallbackButton
        }
#else
        fallbackButton
#endif
    }

    private func performAction() {
        Task { await action() }
    }

    private var fallbackButton: some View {
        Button(action: performAction) {
            Text(title)
                .font(.headline.weight(.bold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical)
                .background(Color(.afoqButtonFill), in: Capsule())
        }
    }
}
