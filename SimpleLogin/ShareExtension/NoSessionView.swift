//
//  NoSessionView.swift
//  ShareExtension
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
            // swiftlint:disable:next line_length
            Text("تتيح لك إضافة المشاركة إنشاء عناوين بديلة دون مغادرة التطبيق الحالي.\nافتح التطبيق وسجّل الدخول أولًا لاستخدام هذه الميزة.")
                .multilineTextAlignment(.center)
                .font(.subheadline)
                .foregroundColor(Color(.darkGray))
                .padding(.horizontal)
        }
    }
}
