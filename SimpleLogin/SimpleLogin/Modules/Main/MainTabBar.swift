//
//  MainTabBar.swift
//  SimpleLogin
//
//  Created by Nhon Nguyen on 03/04/2022.
//

import SwiftUI

struct MainTabBar: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Binding var selectedItem: TabBarItem
    @Namespace private var selectionNamespace
    @State private var tabFrames: [TabBarItem: CGRect] = [:]
    @GestureState private var draggedItem: TabBarItem?
    let onSelectCreate: () -> Void

    private let barSpace = "afoqTabBarSpace"

    private var highlightedItem: TabBarItem {
        draggedItem ?? selectedItem
    }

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
        .afoqGlassBar(reduceTransparency: reduceTransparency)
        .coordinateSpace(name: barSpace)
        .onPreferenceChange(TabFramePreferenceKey.self) { tabFrames = $0 }
        .animation(reduceMotion ? nil : .spring(response: 0.32, dampingFraction: 0.78),
                   value: highlightedItem)
        .padding(.horizontal, 10)
        .padding(.bottom, 4)
    }

    private func tab(for item: TabBarItem) -> some View {
        Button {
            select(item)
        } label: {
            Tab {
                Image(systemName: highlightedItem == item ? item.selectedImage : item.image)
                Text(item.title)
                    .font(.caption)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .padding(.horizontal, 4)
            .frame(maxWidth: UIDevice.current.userInterfaceIdiom != .phone ? 130 : .infinity)
            .frame(minHeight: 48)
            .foregroundColor(highlightedItem == item ? .slPurple : .primary)
            .background {
                if highlightedItem == item {
                    Capsule()
                        .fill(Color.slPurple.opacity(reduceTransparency ? 0.22 : 0.14))
                        .matchedGeometryEffect(id: "selection", in: selectionNamespace)
                        .allowsHitTesting(false)
                }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(selectedItem == item ? .isSelected : [])
        .background {
            GeometryReader { proxy in
                Color.clear.preference(
                    key: TabFramePreferenceKey.self,
                    value: [item: proxy.frame(in: .named(barSpace))]
                )
            }
        }
        .highPriorityGesture(tabDrag)
    }

    // Frame-based selection works in both RTL and LTR without reversing indices.
    // Preview the moving indicator while dragging; commit only on release.
    private var tabDrag: some Gesture {
        DragGesture(minimumDistance: 8, coordinateSpace: .named(barSpace))
            .updating($draggedItem) { value, state, _ in
                guard abs(value.translation.width) > abs(value.translation.height) else { return }
                state = tabAt(value.location)
            }
            .onEnded { value in
                guard abs(value.translation.width) > abs(value.translation.height),
                      let item = tabAt(value.location) else { return }
                select(item)
            }
    }

    private func tabAt(_ location: CGPoint) -> TabBarItem? {
        guard let firstFrame = tabFrames.values.first else { return nil }
        let bounds = tabFrames.values.reduce(firstFrame) { $0.union($1) }
        guard bounds.insetBy(dx: -12, dy: -20).contains(location) else { return nil }
        return tabFrames.min {
            abs($0.value.midX - location.x) < abs($1.value.midX - location.x)
        }?.key
    }

    private func select(_ item: TabBarItem) {
        guard selectedItem != item else { return }
        selectedItem = item
        Vibration.selection.vibrate()
    }

    private var createButton: some View {
        Button(action: onSelectCreate) {
            Image(systemName: "plus")
                .font(.largeTitle.weight(.thin))
                .foregroundColor(.slPurple)
                .frame(width: 46, height: 46)
                .background(Color.slPurple.opacity(0.10), in: Circle())
                .overlay(Circle().strokeBorder(Color.slPurple.opacity(0.4), lineWidth: 1))
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("إنشاء عنوان بديل")
    }
}

private struct TabFramePreferenceKey: PreferenceKey {
    static var defaultValue: [TabBarItem: CGRect] = [:]

    static func reduce(value: inout [TabBarItem: CGRect],
                       nextValue: () -> [TabBarItem: CGRect]) {
        value.merge(nextValue(), uniquingKeysWith: { _, latest in latest })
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

enum TabBarItem: Hashable {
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
