//
//  ColorExtensions.swift
//  SimpleLogin
//
//  Created by Thanh-Nhon Nguyen on 29/10/2021.
//

import SwiftUI

extension UIColor {
    static var slPurple: UIColor {
        UIColor(named: "AccentColor") ?? .brown
    }

    static var proton: UIColor {
        UIColor(named: "ProtonColor") ?? .purple
    }
}

extension Color {
    static var slPurple: Color {
        Color(.slPurple)
    }

    static var proton: Color {
        Color(.proton)
    }
}

extension UIColor {
    static var afoqBackground: UIColor {
        UIColor { traits in
            traits.userInterfaceStyle == .dark
                ? UIColor(red: 0.106, green: 0.098, blue: 0.086, alpha: 1)
                : UIColor(red: 0.976, green: 0.949, blue: 0.890, alpha: 1)
        }
    }

    static var afoqButtonFill: UIColor {
        UIColor(red: 0.502, green: 0.329, blue: 0.184, alpha: 1)
    }
}

extension View {
    @ViewBuilder
    func afoqSurface() -> some View {
        if #available(iOS 16.0, *) {
            self.scrollContentBackground(.hidden)
                .background(Color(.afoqBackground))
        } else {
            self.background(Color(.afoqBackground))
        }
    }
}
