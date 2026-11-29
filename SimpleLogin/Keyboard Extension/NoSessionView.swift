//
//  NoSessionView.swift
//  Keyboard Extension
//
//  Created by Thanh-Nhon Nguyen on 30/01/2022.
//

import SwiftUI

struct NoSessionView: View {
    var body: some View {
        ZStack {
            Image("LogoWithoutName")
                .resizable()
                .scaledToFit()
                .frame(width: UIScreen.main.bounds.width / 2)
                .opacity(0.1)
                .padding()
            // swiftlint:disable:next line_length
            Text("افتح التطبيق وسجّل الدخول. ثم انتقل إلى الإعدادات ← عام ← لوحة المفاتيح ← لوحات المفاتيح وامنح لوحة مفاتيح التطبيق الوصول الكامل.")
                .multilineTextAlignment(.center)
                .font(.subheadline)
                .foregroundColor(Color(.darkGray))
                .padding()
        }
        .background(Color(.systemGray6))
    }
}
