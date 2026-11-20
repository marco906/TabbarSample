//
//  DemoViews.swift
//  TabbarSample
//
//  Created by Marco Wenzel on 20.11.2026.
//

import SwiftUI
import UIKit

struct DemoItem: Identifiable, Hashable {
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

struct DemoProminentSection: View {
    var body: some View {
        Text("Prominent Section")
            .font(.title)
            .foregroundStyle(Color(uiColor: .systemBackground))
            .padding(.horizontal, 16)
            .padding(.vertical, 80)
            .frame(maxWidth: .infinity)
            .background(Color.toolbarTitle)
    }
}

struct DemoInsetSection: View {
    let items: [DemoItem]

    var body: some View {
        VStack(spacing: 0) {
            ForEach(items) { item in
                DemoInsetRow(
                    item: item,
                    showsSeparator: item.id != items.last?.id
                )
            }
        }
        .background(Color(uiColor: .secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
    }
}

struct DemoInsetRow: View {
    let item: DemoItem
    let showsSeparator: Bool

    var body: some View {
        VStack(spacing: 0) {
            NavigationLink(value: item) {
                HStack(spacing: 12) {
                    DemoRow(item: item)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Image(systemName: "chevron.right")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(Color(uiColor: .tertiaryLabel))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 11)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            if showsSeparator {
                Divider()
                    .padding(.leading, 16)
            }
        }
    }
}

struct DemoDetail: View {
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

struct DemoRow: View {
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

let homeItems: [DemoItem] = (1...24).map { index in
    DemoItem(
        id: "home-\(index)",
        title: "Home item \(index)",
        detail: "A sample row on the Home tab."
    )
}

let exploreItems: [DemoItem] = (1...24).map { index in
    DemoItem(
        id: "explore-\(index)",
        title: "Explore item \(index)",
        detail: "A sample row on the Explore tab."
    )
}

let profileItems: [DemoItem] = (1...24).map { index in
    DemoItem(
        id: "profile-\(index)",
        title: "Profile item \(index)",
        detail: "A sample row on the Profile tab."
    )
}
