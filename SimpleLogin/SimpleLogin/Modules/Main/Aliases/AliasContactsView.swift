//
//  AliasContactsView.swift
//  SimpleLogin
//
//  Created by Thanh-Nhon Nguyen on 20/11/2021.
//

import Combine
import SimpleLoginPackage
import SwiftUI

struct AliasContactsView: View {
    @StateObject private var viewModel: AliasContactsViewModel
    @State private var copiedText: String?
    @State private var newContactEmail = ""
    @State private var selectedUrlString: String?
    private let onUpgrade: () -> Void

    init(alias: Alias, session: Session, onUpgrade: @escaping () -> Void) {
        _viewModel = StateObject(wrappedValue: .init(alias: alias, session: session))
        self.onUpgrade = onUpgrade
    }

    var body: some View {
        let showingCopyAlert = makeShowingCopyAlertBinding()
        let showingCreatedContactAlert = makeShowingCreatedContactAlert()
        List {
            Section(header: Text("إنشاء جهة اتصال جديدة"),
                    footer: createContactSectionFooter) {
                HStack {
                    TextField("بريد جهة الاتصال", text: $newContactEmail)
                        .keyboardType(.emailAddress)
                        .textContentType(.emailAddress)
                        .autocapitalization(.none)
                        .textFieldStyle(.roundedBorder)
                    Button("إنشاء") {
                        viewModel.createContact(contactEmail: newContactEmail)
                    }
                    .foregroundColor(.slPurple)
                    .disabled(newContactEmail.isEmpty)
                }
                .buttonStyle(.plain)
            }

            Section {
                if !viewModel.contacts.isEmpty {
                    ForEach(viewModel.contacts, id: \.id) { contact in
                        ContactView(viewModel: viewModel,
                                    copiedText: $copiedText,
                                    contact: contact)
                        .onAppear {
                            viewModel.getMoreContactsIfNeed(currentContact: contact)
                        }
                    }
                } else if !viewModel.isFetchingContacts {
                    Text("لا توجد جهات اتصال")
                        .foregroundColor(.secondary)
                        .font(.body.italic())
                        .frame(maxWidth: .infinity, alignment: .center)
                }

                if viewModel.isFetchingContacts {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .padding()
                }
            }
        }
        .afoqSurface()
        .listStyle(.insetGrouped)
        .refreshable { await viewModel.refresh() }
        .animation(.default, value: viewModel.contacts.count)
        .toolbar {
            ToolbarItem(placement: .principal) {
                AliasNavigationTitleView(alias: viewModel.alias)
            }
        }
        .onAppear {
            viewModel.getMoreContactsIfNeed(currentContact: nil)
        }
        .onReceive(Just(viewModel.createdContact)) { createdContact in
            if createdContact != nil {
                newContactEmail = ""
            }
        }
        .alert("يرجى الترقية لإنشاء جهات اتصال",
               isPresented: $viewModel.shouldUpgrade,
               actions: {
            Button("ترقية", role: nil, action: onUpgrade)
            Button("إلغاء", role: .cancel) {}
        })
        .betterSafariView(urlString: $selectedUrlString)
        .alertToastCopyMessage(isPresenting: showingCopyAlert, message: copiedText)
        .alertToastError($viewModel.error)
        .alertToastLoading(isPresenting: $viewModel.isLoading)
        .alertToastMessage(showingCreatedContactAlert)
    }

    private func makeShowingCopyAlertBinding() -> Binding<Bool> {
        .init(get: {
            copiedText != nil
        }, set: { isShowing in
            if !isShowing {
                copiedText = nil
            }
        })
    }

    private func makeShowingCreatedContactAlert() -> Binding<String?> {
        .init(get: {
            if viewModel.createdContact != nil {
                return "تم إنشاء جهة اتصال جديدة"
            } else {
                return nil
            }
        }, set: { message in
            if message == nil {
                viewModel.handledCreatedContact()
            }
        })
    }

    private var createContactSectionFooter: some View {
        Button("كيف ترسل رسائل من عنوانك البديل؟") {
            selectedUrlString = "https://simplelogin.io/docs/getting-started/send-email/"
        }
        .foregroundColor(.slPurple)
    }
}

private struct ContactView: View {
    @ObservedObject var viewModel: AliasContactsViewModel
    @Binding var copiedText: String?
    let contact: Contact

    var body: some View {
        Menu(content: {
            Section {
                Button(action: {
                    Vibration.soft.vibrate()
                    copiedText = contact.reverseAlias
                    UIPasteboard.general.string = contact.reverseAlias
                }, label: {
                    Label("نسخ العنوان العكسي\n(مع الاسم الظاهر)", systemImage: "doc.on.doc")
                })

                Button(action: {
                    Vibration.soft.vibrate()
                    copiedText = contact.reverseAliasAddress
                    UIPasteboard.general.string = contact.reverseAliasAddress
                }, label: {
                    Label("نسخ العنوان العكسي\n(دون الاسم الظاهر)", systemImage: "doc.on.doc")
                })
            }

            Section {
                Button(action: {
                    if let mailToUrl = URL(string: "mailto:\(contact.reverseAliasAddress)") {
                        UIApplication.shared.open(mailToUrl)
                    }
                }, label: {
                    Label("إرسال بريد إلكتروني", systemImage: "paperplane")
                })
            }

            Section {
                if contact.blockForward {
                    Button(action: {
                        viewModel.toggleContact(contact)
                    }, label: {
                        Label("إلغاء الحظر", systemImage: "hand.thumbsup")
                    })
                } else {
                    Button(action: {
                        viewModel.toggleContact(contact)
                    }, label: {
                        Label("حظر", systemImage: "hand.raised")
                    })
                }
            }

            Section {
                DeleteMenuButton {
                    viewModel.deleteContact(contact)
                }
            }
        }, label: {
            HStack {
                VStack(alignment: .leading) {
                    Text(contact.email)
                        .font(.headline)
                        .foregroundColor(.primary)
                        .multilineTextAlignment(.leading)
                    Text("\(contact.creationDateString) (\(contact.relativeCreationDateString))")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .fixedSize(horizontal: false, vertical: false)
                .opacity(contact.blockForward ? 0.5 : 1)

                Spacer()

                if contact.blockForward {
                    Text("⛔")
                        .font(.title)
                        .padding(.trailing)
                }
            }
            .fixedSize(horizontal: false, vertical: false)
        })
    }
}
