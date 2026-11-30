//
//  OthersView.swift
//  SimpleLogin
//
//  Created by Thanh-Nhon Nguyen on 02/09/2021.
//

import SimpleLoginPackage
import SwiftUI

struct AdvancedView: View {
    @EnvironmentObject private var session: Session
    @State private var showingMailboxesView = false
    @State private var showingCustomDomainsView = false
    @State private var selectedUrlString: String?

    var body: some View {
        NavigationView {
            Form {
                Section(footer: mailboxesSectionFooter) {
                    NavigationLink(
                        isActive: $showingMailboxesView,
                        destination: {
                            MailboxesView(session: session)
                        },
                        label: {
                            Label("صناديق البريد", systemImage: "tray.2.fill")
                        })
                }
                .afoqFormRow()

                Section(footer: customDomainsSectionFooter) {
                    NavigationLink(
                        isActive: $showingCustomDomainsView,
                        destination: {
                            CustomDomainsView(session: session)
                        },
                        label: {
                            Label("النطاقات المخصصة", systemImage: "globe")
                        })
                }
                .afoqFormRow()
            }
            .afoqSurface()
            .navigationTitle("متقدم")

            DetailPlaceholderView(systemIconName: "circle.grid.cross",
                                  message: "اختر قائمة لعرض تفاصيلها هنا")
        }
        .slNavigationView()
        .betterSafariView(urlString: $selectedUrlString)
    }

    private var mailboxesSectionFooter: some View {
        Button("ما صناديق البريد؟") {
            selectedUrlString = "https://simplelogin.io/docs/mailbox/add-mailbox/"
        }
        .foregroundColor(.slPurple)
    }

    private var customDomainsSectionFooter: some View {
        Button("ما النطاقات المخصصة؟") {
            selectedUrlString = "https://simplelogin.io/docs/custom-domain/add-domain/"
        }
        .foregroundColor(.slPurple)
    }
}

struct OthersView_Previews: PreviewProvider {
    static var previews: some View {
        AdvancedView()
    }
}
