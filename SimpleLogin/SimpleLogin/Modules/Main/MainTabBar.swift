//
//  MainTabBar.swift
//  SimpleLogin
//
//  Created by Nhon Nguyen on 03/04/2022.
//

import SwiftUI

struct MainTabBar: View {
    @Binding var selectedItem: TabBarItem
    let onSelectCreate: () -> Void

    var body: some View {
        HStack(spacing: 0) {
            if UIDevice.current.userInterfaceIdiom != .phone {
                Spacer()
            }
            tab(for: .aliases)
            tab(for: .advanced)
            createButton
                .padding(.horizontal, UIDevice.current.userInterfaceIdiom != .phone ? 50 : 0)
            tab(for: .settings)
            tab(for: .myAccount)
            if UIDevice.current.userInterfaceIdiom != .phone {
                Spacer()
            }
        }
        .padding(.vertical, 7)
        .padding(.horizontal, 8)
        .frame(maxWidth: 680)
        .afoqGlassBar()
        .padding(.horizontal, 10)
        .padding(.bottom, 4)
    }

    @ViewBuilder
    private func tab(for item: TabBarItem) -> some View {
        Tab {
            Image(systemName: selectedItem == item ? item.selectedImage : item.image)
            Text(item.title)
                .font(.caption)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .padding(.horizontal, 4)
        .frame(maxWidth: UIDevice.current.userInterfaceIdiom != .phone ? 130 : .infinity)
        .frame(minHeight: 48)
        .foregroundColor(selectedItem == item ? .slPurple : .primary)
        .background {
            if selectedItem == item {
                Capsule().fill(Color.slPurple.opacity(0.13))
            }
        }
        .contentShape(Rectangle())
        .accessibilityAddTraits(.isButton)
        .accessibilityAddTraits(selectedItem == item ? .isSelected : [])
        .onTapGesture {
            selectedItem = item
        }
    }

    @ViewBuilder
    private var createButton: some View {
        let foregroundColor: Color = .slPurple
        Image(systemName: "plus")
            .font(.largeTitle.weight(.thin))
            .foregroundColor(foregroundColor)
            .frame(width: 46, height: 46)
            .background(Color.slPurple.opacity(0.15), in: Circle())
            .overlay(Circle().strokeBorder(foregroundColor.opacity(0.5), lineWidth: 1))
            .contentShape(Circle())
            .accessibilityLabel("إنشاء عنوان بديل")
            .accessibilityAddTraits(.isButton)
            .onTapGesture(perform: onSelectCreate)
    }
}

// swiftlint:disable:next type_name
struct Tab<Content: View>: View {
    @ViewBuilder let content: () -> Content

    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .phone {
            VStack {
                content()
            }
        } else {
            HStack {
                content()
            }
        }
    }
}

enum TabBarItem {
    case aliases, advanced, myAccount, settings

    var title: String {
        switch self {
        case .aliases:
            return "العناوين البديلة"
        case .advanced:
            return "متقدم"
        case .myAccount:
            return "حسابي"
        case .settings:
            return "الإعدادات"
        }
    }

    var image: String {
        switch self {
        case .aliases:
            return "at"
        case .advanced:
            return "circle.grid.cross"
        case .myAccount:
            return "person"
        case .settings:
            return "gear.circle"
        }
    }

    var selectedImage: String {
        switch self {
        case .aliases:
            return "at"
        case .advanced:
            return "circle.grid.cross.fill"
        case .myAccount:
            return "person.fill"
        case .settings:
            return "gear.circle.fill"
        }
    }
}

struct DummyMainView: View {
    @State private var selectedItem = TabBarItem.aliases

    var body: some View {
        VStack {
            ZStack {
                Text("مرحبًا")
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            MainTabBar(selectedItem: $selectedItem) {}
        }
    }
}

struct DummyMainView_Previews: PreviewProvider {
    static var previews: some View {
        DummyMainView()
            .previewDevice(PreviewDevice(rawValue: "iPhone 13 Pro Max"))

        DummyMainView()
            .previewDevice(PreviewDevice(rawValue: "iPad Pro (12.9-inch) (5th generation) (15.2)"))
            .preferredColorScheme(.dark)
    }
}
