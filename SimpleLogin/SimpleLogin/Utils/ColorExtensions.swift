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

// Keep content readable; Liquid Glass belongs to the floating control layer.
struct AfoqBackdrop: View {
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    var body: some View {
        ZStack {
            Color(.afoqBackground)
            if !reduceTransparency {
                LinearGradient(colors: [.slPurple.opacity(0.13), .clear, .slPurple.opacity(0.09)],
                               startPoint: .topLeading, endPoint: .bottomTrailing)
            }
        }
        .allowsHitTesting(false)
    }
}

private struct AfoqPanelModifier: ViewModifier {
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    let radius: CGFloat

    func body(content: Content) -> some View {
        let shape = RoundedRectangle(cornerRadius: radius, style: .continuous)
        content
            .background {
                if reduceTransparency {
                    shape.fill(Color(.secondarySystemBackground))
                } else {
                    shape.fill(.regularMaterial)
                }
            }
            .overlay {
                shape.strokeBorder(Color.slPurple.opacity(0.19), lineWidth: 0.75)
                    .allowsHitTesting(false)
            }
    }
}

private struct AfoqRowBackground: View {
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    var body: some View {
        Color(.secondarySystemGroupedBackground)
            .opacity(reduceTransparency ? 1 : 0.82)
    }
}

extension View {
    @ViewBuilder
    func afoqSurface() -> some View {
        if #available(iOS 16.0, *) {
            self.scrollContentBackground(.hidden)
                .background(AfoqBackdrop().ignoresSafeArea())
        } else {
            self.background(AfoqBackdrop())
        }
    }

    func afoqPanel(radius: CGFloat = 18) -> some View {
        modifier(AfoqPanelModifier(radius: radius))
    }

    func afoqFormRow() -> some View {
        listRowBackground(AfoqRowBackground())
    }

    @ViewBuilder
    func afoqHideSystemTabBar() -> some View {
        if #available(iOS 16.0, *) {
            self.toolbar(.hidden, for: .tabBar)
        } else {
            self
        }
    }

    @ViewBuilder
    func afoqGlassBar(reduceTransparency: Bool) -> some View {
        if reduceTransparency {
            self.background(Color(.secondarySystemBackground), in: Capsule())
        } else {
#if compiler(>=6.2)
            if #available(iOS 26.0, *) {
                self.glassEffect(.clear.interactive(), in: Capsule())
            } else {
                self.background(.ultraThinMaterial, in: Capsule())
            }
#else
            self.background(.ultraThinMaterial, in: Capsule())
#endif
        }
    }
}
