//
//  ApiUrlView.swift
//  SimpleLogin
//
//  Created by Thanh-Nhon Nguyen on 28/08/2021.
//

import AlertToast
import SwiftUI

struct ApiUrlView: View {
    @EnvironmentObject private var preferences: Preferences
    @Environment(\.presentationMode) private var presentationMode
    @State private var isEditing = false
    @State private var currentApiUrl: String
    @State private var error: Error?
    let apiUrl: String

    init(apiUrl: String) {
        self.apiUrl = apiUrl
        self._currentApiUrl = .init(initialValue: apiUrl)
    }

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("رابط واجهة البرمجة الحالي"),
                        footer: warningText) {
                    if isEditing {
                        TextField("", text: $currentApiUrl)
                            .environment(\.layoutDirection, .leftToRight)
                            .keyboardType(.URL)
                            .autocapitalization(.none)
                            .disableAutocorrection(true)
                            .foregroundColor(.blue)
                    } else {
                        Text(currentApiUrl)
                    }
                }

                Section(footer: defaultApiUrlView) {
                    Button(action: {
                        currentApiUrl = kDefaultApiUrlString
                        save()
                    }, label: {
                        Text("استعادة القيمة الافتراضية")
                            .frame(maxWidth: .infinity)
                            .multilineTextAlignment(.center)
                    })
                }
            }
            .afoqSurface()
            .navigationBarTitle("رابط واجهة البرمجة", displayMode: .inline)
            .navigationBarItems(leading: closeOrCancelButton,
                                trailing: editOrDoneButton)
        }
        .accentColor(.slPurple)
        .alertToastError($error)
    }

    private var defaultApiUrlView: some View {
        Text("القيمة الافتراضية هي ") +
            Text(kDefaultApiUrlString)
            .fontWeight(.bold)
    }

    private var warningText: some View {
        Text("تحذير: لا تغيّر رابط واجهة البرمجة إلا إذا كنت تستضيف الخدمة على خادمك الخاص.")
        .font(.footnote)
        .foregroundColor(.red)
    }

    private var closeOrCancelButton: some View {
        Button(action: {
            if isEditing {
                currentApiUrl = apiUrl
                isEditing = false
            } else {
                presentationMode.wrappedValue.dismiss()
            }
        }, label: {
            Text(isEditing ? "إلغاء" : "إغلاق")
        })
    }

    private var editOrDoneButton: some View {
        Button(action: {
            if isEditing {
                save()
            } else {
                isEditing = true
            }
        }, label: {
            Text(isEditing ? "تم" : "تعديل")
        })
    }

    private func save() {
        guard URL(string: currentApiUrl) != nil else {
            error = SLError.invalidApiUrl(currentApiUrl)
            return
        }
        isEditing = false
        preferences.apiUrl = currentApiUrl
    }
}

struct ApiUrlView_Previews: PreviewProvider {
    static var previews: some View {
        ApiUrlView(apiUrl: "https://google.com")
    }
}
