//
//  ContentView.swift
//  TabbarSample
//
//  Created by Marco Wenzel on 19.11.2026.
//

import SwiftUI
import UIKit

struct ContentView: View {
    init() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithDefaultBackground()
        let titleColor = UIColor(named: "ToolbarTitle") ?? .label
        appearance.titleTextAttributes = [.foregroundColor: titleColor]
        appearance.largeTitleTextAttributes = [.foregroundColor: titleColor]

        let navigationBar = UINavigationBar.appearance()
        navigationBar.standardAppearance = appearance
        navigationBar.scrollEdgeAppearance = appearance
        navigationBar.compactAppearance = appearance
        navigationBar.compactScrollEdgeAppearance = appearance
    }

    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                DemoTab(title: "Home", items: homeItems)
            }

            Tab("Explore", systemImage: "safari") {
                DemoTab(title: "Explore", items: exploreItems)
            }

            Tab("Profile", systemImage: "person.crop.circle") {
                DemoTab(title: "Profile", items: profileItems)
            }
        }
    }
}

struct DemoTab: View {
    let title: LocalizedStringKey
    let items: [DemoItem]

    @State private var toolbarVisibility: Visibility = .visible
    @State private var lastContentOffset: CGFloat = 0.0

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    DemoProminentSection()
                    DemoInsetSection(items: items)
                }
            }
            .background {
                Color(uiColor: .systemGroupedBackground)
                    .ignoresSafeArea()
            }
            .onScrollPhaseChange { oldPhase, newPhase, context in
                let currentOffset = context.geometry.contentOffset.y
                let isScrollingDown = currentOffset > lastContentOffset

                switch newPhase {
                case .interacting, .tracking:
                    break
                case .animating, .decelerating:
                    if oldPhase == .interacting || oldPhase == .tracking {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            toolbarVisibility = isScrollingDown ? .hidden : .visible
                        }
                    }
                case .idle:
                    if oldPhase != .idle && abs(currentOffset - lastContentOffset) > 0 {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            toolbarVisibility = isScrollingDown ? .hidden : .visible
                        }
                    }
                }

                lastContentOffset = currentOffset
            }
            .navigationTitle(title)
            .toolbarTitleDisplayMode(.inlineLarge)
            .navigationDestination(for: DemoItem.self) { item in
                DemoDetail(item: item)
            }
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Image(systemName: "gear")
                }
            }
            .toolbarVisibility(toolbarVisibility, for: .navigationBar)
        }
    }
}

#Preview {
    ContentView()
}
