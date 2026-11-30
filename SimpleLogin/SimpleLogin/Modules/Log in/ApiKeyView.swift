//
//  ApiKeyView.swift
//  SimpleLogin
//
//  Created by Thanh-Nhon Nguyen on 03/08/2021.
//

import Combine
import SimpleLoginPackage
import SwiftUI

struct ApiKeyView: View {
    @Environment(\.presentationMode) private var presentationMode
    @StateObject private var viewModel: ApiKeyViewModel
    @State private var showingLoadingAlert = false
    @State private var value = ""
    let onSetApiKey: (ApiKey) -> Void

    init(apiService: APIServiceProtocol, onSetApiKey: @escaping (ApiKey) -> Void) {
        _viewModel = StateObject(wrappedValue: .init(apiService: apiService))
        self.onSetApiKey = onSetApiKey
    }

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text(""),
                        footer: footerText) {
                    TextField("أدخل مفتاح واجهة البرمجة", text: $value)
                        .environment(\.layoutDirection, .leftToRight)
                        .disableAutocorrection(true)
                        .autocapitalization(.none)
                }

                Section {
                    Button(action: {
                        viewModel.checkApiKey(apiKey: ApiKey(value: value))
                    }, label: {
                        Text("تعيين مفتاح واجهة البرمجة")
                            .frame(maxWidth: .infinity)
                            .multilineTextAlignment(.center)
                    })
                        .disabled(value.isEmpty)
                }
            }
            .afoqSurface()
            .navigationBarTitle("تسجيل الدخول بمفتاح واجهة البرمجة", displayMode: .inline)
            .navigationBarItems(leading: Button(action: {
                presentationMode.wrappedValue.dismiss()
            }, label: {
                Text("إغلاق")
            }))
        }
        .accentColor(.slPurple)
        .onReceive(Just(viewModel.isLoading)) { isLoading in
            showingLoadingAlert = isLoading
        }
        .onReceive(Just(viewModel.apiKey)) { apiKey in
            if let apiKey = apiKey {
                onSetApiKey(apiKey)
            }
        }
        .alertToastLoading(isPresenting: $showingLoadingAlert)
        .alertToastError($viewModel.error)
    }

    private var footerText: some View {
        // swiftlint:disable:next line_length
        Text("تحذير: احتفظ بمفاتيح واجهة البرمجة سرية مثل كلمات المرور، إذ يمكن استخدامها للوصول إلى حسابك.")
            .foregroundColor(.red)
    }
}
