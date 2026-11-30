//
//  SecondaryButton.swift
//  SimpleLogin
//
//  Created by Nhon Nguyen on 25/02/2022.
//

import SwiftUI

struct SecondaryButton: View {
    let title: String
    let action: () -> Void

    @ViewBuilder
    var body: some View {
#if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            Button(action: action) {
                Text(title)
                    .font(.headline.weight(.bold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.glass)
            .tint(.slPurple)
        } else {
            fallbackButton
        }
#else
        fallbackButton
#endif
    }

    private var fallbackButton: some View {
        Button(action: action) {
            Text(title)
                .font(.headline.weight(.bold))
                .foregroundColor(.slPurple)
                .frame(maxWidth: .infinity)
                .padding(.vertical)
                .afoqPanel(radius: 24)
        }
    }
}
