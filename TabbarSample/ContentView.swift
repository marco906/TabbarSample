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
                DemoTab(title: "Grüezi", items: homeItems, showsProminentSection: true)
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

private struct StretchyHeaderBackground: View {
    let color: Color

    var body: some View {
        GeometryReader { proxy in
            let stretch = max(0, proxy.frame(in: .scrollView(axis: .vertical)).minY)
            color
                .frame(width: proxy.size.width, height: proxy.size.height + stretch)
                .offset(y: -stretch)
        }
    }
}

enum DemoSection: String,Hashable, Identifiable {
    case prominent
    case nomal
    
    var id: String { rawValue }
}

struct DemoTab: View {
    let title: String
    let items: [DemoItem]
    var showsProminentSection = false
    
    @State private var toolbarColorScheme: ColorScheme?
    @State private var hideScrolledge: Bool
    @State private var position = ScrollPosition(idType: DemoSection.self, edge: .top)
    @State private var navigationTitle = ""
    @Environment(\.colorScheme) private var colorScheme
    
    init(title: String, items: [DemoItem], showsProminentSection: Bool = false) {
        self.title = title
        self.items = items
        self.showsProminentSection = showsProminentSection
        self.toolbarColorScheme = nil
        self.hideScrolledge = showsProminentSection
        self._navigationTitle = State(initialValue: title)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    if showsProminentSection {
                        DemoProminentSection()
                            .background {
                                StretchyHeaderBackground(color: Color.toolbarTitle)
                            }
                            .id(DemoSection.prominent)
                            .onScrollVisibilityChange(threshold: 0.85) { visible in
                                if visible {
                                    navigationTitle = title
                                } else {
                                    navigationTitle = ""
                                }
                            }
                            .onScrollVisibilityChange(threshold: 0.2) { visible in
                                if position.viewID(type: DemoSection.self) == .prominent && !visible {
                                    return
                                }
                                hideScrolledge = visible
                                let inverted: ColorScheme = colorScheme == .dark ? .light : .dark
                                toolbarColorScheme = visible ? inverted : nil
                            }
                    }
                    
                    DemoInsetSection(items: items)
                        .id(DemoSection.nomal)
                }
            }
            .scrollPosition($position)
            .edgesIgnoringSafeArea(showsProminentSection ? .top : [])
            .navigationTitle(navigationTitle)
            .toolbarTitleDisplayMode(.inlineLarge)
            .toolbarColorScheme(toolbarColorScheme, for: .navigationBar)
            .navigationDestination(for: DemoItem.self) { item in
                DemoDetail(item: item)
            }
            .scrollEdgeEffectHidden(hideScrolledge, for: .top)
            .scrollEdgeEffectStyle(.soft, for: .all)
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Image(systemName: "star")
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
