//
//  AboutView.swift
//  SimpleLogin
//
//  Created by Thanh-Nhon Nguyen on 02/09/2021.
//

import SwiftUI

private let kVersionName =
    (Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String) ?? "?"
private let kBuildNumber =
    (Bundle.main.infoDictionary?["CFBundleVersion"] as? String) ?? "?"

struct AboutView: View {
    @State private var selectedUrlString: String?

    var body: some View {
        Form {
            Section(header: Text("كيف يعمل؟")) {
                Image("Schema")
                    .resizable()
                    .scaledToFit()
                NavigationLink(
                    destination: {
                        HowItWorksView()
                    },
                    label: {
                        Text("مزيد من التفاصيل")
                    })
            }

            Section {
                systemImageLabel(title: "الشروط والأحكام",
                                 systemImageName: "doc.plaintext.fill",
                                 urlString: "https://simplelogin.io/terms/")

                systemImageLabel(title: "سياسة الخصوصية",
                                 systemImageName: "hand.raised.fill",
                                 urlString: "https://simplelogin.io/privacy/")

                systemImageLabel(title: "الأمان",
                                 systemImageName: "lock.shield",
                                 urlString: "https://simplelogin.io/security/")
            }

            Section {
                systemImageLabel(title: "الموقع الإلكتروني",
                                 systemImageName: "globe",
                                 urlString: "https://simplelogin.io/")

                customImageLabel(title: "منتدى غيت هاب",
                                 imageName: "Github",
                                 urlString: "https://github.com/simple-login/app/discussions")
            }

            Section {
                systemImageLabel(title: "الأسئلة الشائعة",
                                 systemImageName: "person.fill.questionmark",
                                 urlString: "https://simplelogin.io/faq/")

                systemImageLabel(title: "المدونة",
                                 systemImageName: "newspaper.fill",
                                 urlString: "https://simplelogin.io/blog/")

                systemImageLabel(title: "فريقنا",
                                 systemImageName: "person.3.fill",
                                 urlString: "https://simplelogin.io/about/")
            }

            Section {
                customImageLabel(title: "غيت هاب",
                                 imageName: "Github",
                                 urlString: "https://github.com/simple-login/")

                customImageLabel(title: "تويتر",
                                 imageName: "Twitter",
                                 urlString: "https://twitter.com/simplelogin")

                customImageLabel(title: "ريديت",
                                 imageName: "Reddit",
                                 urlString: "https://www.reddit.com/r/Simplelogin/")

                customImageLabel(title: "برودكت هنت",
                                 imageName: "ProductHunt",
                                 urlString: "https://www.producthunt.com/posts/simplelogin")
            }

            Section(content: {
                URLButton(urlString: "mailto:support@simplelogin.zendesk.com") {
                    Label("راسلنا", systemImage: "envelope.fill")
                }
            }, header: {
                Text("هل لديك سؤال؟")
            }, footer: {
                VStack {
                    Text("الإصدار \(kVersionName) (البنية \(kBuildNumber))")
                        .fontWeight(.medium)
                    Spacer()
                    // swiftlint:disable:next line_length
                    Text("التطبيق من إنتاج شركة سيمبل لوغ إن المسجلة في فرنسا برقم التسجيل 884302134.")
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity, alignment: .center)
            })
        }
        .navigationTitle("حول التطبيق")
        .betterSafariView(urlString: $selectedUrlString)
    }

    private func systemImageLabel(title: String,
                                  systemImageName: String,
                                  urlString: String) -> some View {
        Label(title, systemImage: systemImageName)
            .accentColor(Color(.label))
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
            .onTapGesture {
                selectedUrlString = urlString
            }
    }

    private func customImageLabel(title: String,
                                  imageName: String,
                                  urlString: String) -> some View {
        Label(title: {
            Text(title)
        }, icon: {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 20, height: 20)
        })
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
            .onTapGesture {
                selectedUrlString = urlString
            }
    }
}

struct AboutView_Previews: PreviewProvider {
    static var previews: some View {
        AboutView()
    }
}
