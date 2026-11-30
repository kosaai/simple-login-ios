//
//  SettingsView.swift
//  SimpleLogin
//
//  Created by Nhon Nguyen on 08/04/2022.
//

import AlertToast
import SimpleLoginPackage
import SwiftUI

struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    @StateObject private var localAuthenticator = LocalAuthenticator()
    @State private var showingAboutView = false

    var body: some View {
        NavigationView {
            Form {
                if localAuthenticator.biometryType != .none {
                    BiometricAuthenticationSection()
                        .environmentObject(localAuthenticator)
                        .afoqFormRow()
                }
                LocalSettingsSection()
                    .afoqFormRow()
                AliasDisplayModeSection()
                    .afoqFormRow()
                KeyboardExtensionSection()
                    .afoqFormRow()
                RateAndTipsSection()
                    .afoqFormRow()
                AboutSection(showingAboutView: $showingAboutView)
                    .afoqFormRow()
            }
            .afoqSurface()
            .navigationTitle("الإعدادات")
            .onAppear {
                if UIDevice.current.userInterfaceIdiom != .phone, !showingAboutView {
                    showingAboutView = true
                }
            }
        }
        .slNavigationView()
        .alertToastMessage($localAuthenticator.message)
        .alertToastError($localAuthenticator.error)
    }
}

private struct BiometricAuthenticationSection: View {
    @EnvironmentObject private var localAuthenticator: LocalAuthenticator
    @AppStorage(kUltraProtectionEnabled) var ultraProtectionEnabled = false

    var body: some View {
        Section(content: {
            Toggle(isOn: $localAuthenticator.biometricAuthEnabled) {
                Label(localAuthenticator.biometryType.description,
                      systemImage: localAuthenticator.biometryType.systemImageName)
            }
            .toggleStyle(SwitchToggleStyle(tint: .slPurple))

            if localAuthenticator.biometricAuthEnabled {
                VStack {
                    Toggle(isOn: $ultraProtectionEnabled) {
                        Label {
                            Text("حماية مشددة")
                        } icon: {
                            if #available(iOS 15, *) {
                                Image(systemName: "bolt.shield")
                            } else {
                                Image(systemName: "shield")
                            }
                        }
                    }
                    .toggleStyle(SwitchToggleStyle(tint: .slPurple))

                    Text("طلب المصادقة المحلية عند العودة إلى التطبيق")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }, header: {
            Text("المصادقة المحلية")
        }, footer: {
            Text("منع الوصول غير المصرح به إلى التطبيق على هذا الجهاز")
        })
    }
}

/// For settings that are local like haptic effect & dark mode
private struct LocalSettingsSection: View {
    @AppStorage(kHapticFeedbackEnabled) private var hapticEffectEnabled = true
    @AppStorage(kForceDarkMode) private var forceDarkMode = false

    var body: some View {
        Section {
            Toggle("الاستجابة اللمسية", isOn: $hapticEffectEnabled)
                .toggleStyle(SwitchToggleStyle(tint: .slPurple))

            VStack {
                Toggle("فرض الوضع الداكن", isOn: $forceDarkMode)
                    .toggleStyle(SwitchToggleStyle(tint: .slPurple))

                Text("أعد تشغيل التطبيق لتفعيل هذا الخيار")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

private struct AliasDisplayModeSection: View {
    @AppStorage(kAliasDisplayMode) var aliasDisplayMode: AliasDisplayMode = .default
    @State private var showingSampleData = false

    var body: some View {
        Section(content: {
            VStack {
                Picker(selection: $aliasDisplayMode,
                       label: Text(aliasDisplayMode.description)) {
                    ForEach(AliasDisplayMode.allCases, id: \.self) { mode in
                        Text(mode.description)
                            .tag(mode)
                    }
                }
                       .pickerStyle(SegmentedPickerStyle())

                if showingSampleData {
                    AliasCompactView(alias: Alias.sample,
                                     onCopy: {},
                                     onSendMail: {},
                                     onToggle: {},
                                     onPin: {},
                                     onUnpin: {},
                                     onDelete: {})
                }
            }
        }, header: {
            Text("طريقة عرض العناوين البديلة")
        })
        .onChange(of: aliasDisplayMode) { _ in
            showingSampleData = true
        }
    }
}

private struct KeyboardExtensionSection: View {
    @AppStorage(kKeyboardExtensionMode, store: .shared)
    private var keyboardExtensionMode: KeyboardExtensionMode = .all
    @State private var showingExplanation = false

    var body: some View {
        Section(header: Text("إضافة لوحة المفاتيح"),
                footer: footerView) {
            Picker(selection: $keyboardExtensionMode,
                   label: Text(keyboardExtensionMode.title)) {
                ForEach(KeyboardExtensionMode.allCases, id: \.self) { mode in
                    Text(mode.title)
                        .tag(mode)
                }
            }
                   .pickerStyle(SegmentedPickerStyle())
                   .sheet(isPresented: $showingExplanation) {
                       KeyboardFullAccessExplanationView()
                   }
        }
    }

    private var footerView: some View {
        VStack {
            // swiftlint:disable:next line_length
            Text("يجب تفعيل لوحة المفاتيح ومنحها الوصول الكامل لاستخدامها.\nانتقل إلى الإعدادات ← عام ← لوحة المفاتيح ← لوحات المفاتيح.")
            HStack {
                Button(action: {
                    UIApplication.shared.openSettings()
                }, label: {
                    Text("فتح الإعدادات")
                        .fontWeight(.medium)
                        .foregroundColor(.slPurple)
                })

                Text("•")

                Button(action: {
                    showingExplanation = true
                }, label: {
                    Text("لماذا الوصول الكامل؟")
                        .fontWeight(.medium)
                        .foregroundColor(.slPurple)
                })

                Spacer()
            }
        }
    }
}

private struct KeyboardFullAccessExplanationView: View {
    @Environment(\.presentationMode) private var presentationMode

    var body: some View {
        NavigationView {
            ScrollView {
                VStack {
                    // swiftlint:disable line_length
                    Text("""
        تعتمد معظم وظائف التطبيق على إرسال طلبات إلى خادمنا. يرفق مفتاح واجهة البرمجة بكل طلب للتحقق من هويتك.

        عند تسجيل الدخول بنجاح، يرسل الخادم مفتاحًا صالحًا ويحفظه التطبيق في مجموعة سلسلة المفاتيح لإعادة استخدامه دون طلب المصادقة مرة أخرى.

        تحتاج إضافة لوحة المفاتيح إلى الوصول إلى المفتاح المحفوظ لإرسال الطلبات بنفسها، مثل عرض العناوين البديلة وإنشاء عناوين جديدة. يتطلب ذلك الوصول الكامل. لا تسجل لوحة المفاتيح ما تكتبه ولا تشاركه.

        معلومات تقنية إضافية [هنا](https://developer.apple.com/documentation/uikit/keyboards_and_input/creating_a_custom_keyboard/configuring_open_access_for_a_custom_keyboard).
        """)
                    // swiftlint:enable line_length
                    HStack {
                        Text("هل تحتاج إلى مزيد من المعلومات؟")
                        URLButton(urlString: "mailto:support@simplelogin.zendesk.com",
                                  foregroundColor: .slPurple) {
                            Label("راسلنا", systemImage: "envelope.fill")
                        }
                    }
                    .padding(.top)
                }
                    .padding()
            }
            .navigationTitle("لماذا الوصول الكامل؟")
            .navigationBarItems(leading: closeButton)
        }
    }

    private var closeButton: some View {
        Button(action: {
            presentationMode.wrappedValue.dismiss()
        }, label: {
            Text("إغلاق")
        })
    }
}

private struct RateAndTipsSection: View {
    var body: some View {
        Section {
            Button(action: openAppStore) {
                Label(title: {
                    Text("تقييم تطبيق SimpleLogin الأصلي")
                        .foregroundColor(Color(.label))
                }, icon: {
                    Text("🌟")
                })
            }

            NavigationLink(destination: {
                TipsView(isFirstTime: false)
            }, label: {
                Label(title: {
                    Text("نصائح")
                }, icon: {
                    Text("💡")
                })
            })
        }
    }

    private func openAppStore() {
        let urlString = "https://apps.apple.com/app/id1494359858?action=write-review"
        guard let writeReviewURL = URL(string: urlString) else { return }
        UIApplication.shared.open(writeReviewURL, options: [:])
    }
}

private struct AboutSection: View {
    @Binding var showingAboutView: Bool

    var body: some View {
        Section {
            NavigationLink(
                isActive: $showingAboutView,
                destination: {
                    AboutView()
                },
                label: {
                    Label("حول التطبيق", systemImage: "info.circle")
                })
        }
    }
}

enum AliasDisplayMode: Int, CaseIterable {
    // swiftlint:disable:next explicit_enum_raw_value
    case `default` = 0, comfortable, compact

    var description: String {
        switch self {
        case .default: return "افتراضي"
        case .comfortable: return "مريح"
        case .compact: return "مدمج"
        }
    }
}
