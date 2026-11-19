//
//  ContentView.swift
//  TabbarSample
//
//  Created by Marco Wenzel on 19.11.2026.
//

import SwiftUI

struct ContentView: View {
    init() {
        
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

private struct DemoItem: Identifiable, Hashable {
    let id: String
    let title: LocalizedStringResource
    let detail: LocalizedStringResource

    static func == (lhs: DemoItem, rhs: DemoItem) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

private struct DemoTab: View {
    let title: LocalizedStringKey
    let items: [DemoItem]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("Prominent Section")
                        .font(.title)
                        .foregroundStyle(Color(uiColor: .systemBackground))
                        .frame(maxWidth: .infinity)
                }
                .padding(.vertical, 64)
                .listRowBackground(Color.primary)
                
                ForEach(items) { item in
                    NavigationLink(value: item) {
                        DemoRow(item: item)
                    }
                }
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
        }
    }
}

private struct DemoDetail: View {
    let item: DemoItem

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(item.title)
                .font(.title2)
            Text(item.detail)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .navigationTitle(item.title)
        .toolbarTitleDisplayMode(.inline)
    }
}

private struct DemoRow: View {
    let item: DemoItem

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(item.title)
            Text(item.detail)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

private let homeItems: [DemoItem] = (1...24).map { index in
    DemoItem(
        id: "home-\(index)",
        title: "Home item \(index)",
        detail: "A sample row on the Home tab."
    )
}

private let exploreItems: [DemoItem] = (1...24).map { index in
    DemoItem(
        id: "explore-\(index)",
        title: "Explore item \(index)",
        detail: "A sample row on the Explore tab."
    )
}

private let profileItems: [DemoItem] = (1...24).map { index in
    DemoItem(
        id: "profile-\(index)",
        title: "Profile item \(index)",
        detail: "A sample row on the Profile tab."
    )
}

#Preview {
    ContentView()
}
