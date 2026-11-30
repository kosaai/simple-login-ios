//
//  MailboxesView.swift
//  SimpleLogin
//
//  Created by Thanh-Nhon Nguyen on 12/01/2022.
//

import Combine
import SimpleLoginPackage
import SwiftUI

struct MailboxesView: View {
    @StateObject private var viewModel: MailboxesViewModel
    @State private var showingAddMailboxAlert = false
    @State private var showingLoadingAlert = false
    @State private var mailboxToBeDeleted: Mailbox?

    init(session: Session) {
        _viewModel = StateObject(wrappedValue: .init(session: session))
    }

    var body: some View {
        let showingDeletionAlert = Binding<Bool>(get: {
            mailboxToBeDeleted != nil
        }, set: { isShowing in
            if !isShowing {
                mailboxToBeDeleted = nil
            }
        })

        List {
            ForEach(viewModel.mailboxes, id: \.id) { mailbox in
                MailboxView(viewModel: viewModel,
                            mailboxToBeDeleted: $mailboxToBeDeleted,
                            mailbox: mailbox)
            }
            .navigationBarTitle("صناديق البريد")
        }
        .animation(.default, value: viewModel.mailboxes.count)
        .afoqSurface()
        .listStyle(InsetGroupedListStyle())
        .ignoresSafeArea(.keyboard)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    Vibration.light.vibrate()
                    showingAddMailboxAlert = true
                }, label: {
                    Image(systemName: "plus")
                })
            }
        }
        .task { await viewModel.refresh(force: false) }
        .refreshable { await viewModel.refresh(force: true) }
        .onReceive(Just(viewModel.isLoading)) { isLoading in
            showingLoadingAlert = isLoading
        }
        .alert(isPresented: showingDeletionAlert) {
            deletionAlert
        }
        .textFieldAlert(isPresented: $showingAddMailboxAlert,
                        config: addMailboxConfig)
        .alertToastLoading(isPresenting: $showingLoadingAlert)
        .alertToastError($viewModel.error)
    }

    private var deletionAlert: Alert {
        guard let mailboxToBeDeleted = mailboxToBeDeleted else {
            return .init(title: Text("لم يُحدد صندوق بريد للحذف"),
                         message: nil,
                         dismissButton: .cancel())
        }
        let deleteButton = Alert.Button.destructive(Text("نعم، احذف صندوق البريد")) {
            viewModel.delete(mailbox: mailboxToBeDeleted)
        }
        return .init(title: Text("حذف \(mailboxToBeDeleted.email)؟"),
                     // swiftlint:disable:next line_length
                     message: Text("ستُحذف أيضًا العناوين البديلة المرتبطة بصندوق البريد هذا. لا يمكن التراجع عن العملية. يرجى التأكيد."),
                     primaryButton: .cancel(),
                     secondaryButton: deleteButton)
    }

    private var addMailboxConfig: TextFieldAlertConfig {
        TextFieldAlertConfig(title: "صندوق بريد جديد",
                             message: "ستُرسل رسالة تحقق إلى هذا البريد الإلكتروني",
                             placeholder: "مثال: john.doe@example.com",
                             keyboardType: .emailAddress,
                             autocapitalizationType: .none,
                             clearButtonMode: .never,
                             actionTitle: "إرسال") { newMailbox in
            if let newMailbox = newMailbox {
                viewModel.addMailbox(email: newMailbox)
            }
        }
    }
}

private struct MailboxView: View {
    @ObservedObject var viewModel: MailboxesViewModel
    @Binding var mailboxToBeDeleted: Mailbox?
    let mailbox: Mailbox

    var body: some View {
        Menu(content: {
            if !mailbox.default {
                if mailbox.verified {
                    Section {
                        Button(action: {
                            viewModel.makeDefault(mailbox: mailbox)
                        }, label: {
                            Text("تعيين كافتراضي")
                        })
                    }
                }

                Section {
                    DeleteMenuButton {
                        Vibration.warning.vibrate(fallBackToOldSchool: true)
                        mailboxToBeDeleted = mailbox
                    }
                }
            }
        }, label: {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(mailbox.email)
                        .fontWeight(.semibold)
                        .foregroundColor(mailbox.verified ? .primary : .secondary)
                    Text("\(mailbox.relativeCreationDateString) • عدد العناوين البديلة: \(mailbox.aliasCount)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Spacer()

                if mailbox.default {
                    LabelText(text: "افتراضي")
                }

                if !mailbox.verified {
                    BorderedText.unverified
                }
            }
        })
    }
}
