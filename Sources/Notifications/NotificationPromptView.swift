//
//  NotificationPromptView.swift
//  Notifications
//
//  Created by Caio Mello on 29.12.26.
//

import SwiftUI

public struct NotificationPromptView: View {
    public let title: LocalizedStringResource?
    public let message: LocalizedStringResource
    public let accept: () -> Void
    public let deny: () -> Void

    public init(
        title: LocalizedStringResource? = nil,
        message: LocalizedStringResource,
        accept: @escaping () -> Void,
        deny: @escaping () -> Void
    ) {
        self.title = title
        self.message = message
        self.accept = accept
        self.deny = deny
    }

    public var body: some View {
        ViewThatFits(in: .vertical) {
            ForEach([96, 88, 80, 72, 64, 56], id: \.self) { iconSize in
                NotificationPromptContent(iconSize: iconSize, title: title, message: message)
            }

            ScrollView {
                NotificationPromptContent(iconSize: 56, title: title, message: message)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .safeAreaBar(edge: .bottom) {
            VStack(spacing: 12) {
                Button(action: accept) {
                    Text("Enable Notifications")
                        .foregroundStyle(.black)
                }
                .buttonStyle(.glassProminent)

                Button("Not Now", action: deny)
                    .buttonStyle(.glass)
                    .tint(.primary)
            }
            .font(.headline)
            .controlSize(.extraLarge)
            .buttonSizing(.flexible)
            .dynamicTypeSize(...DynamicTypeSize.accessibility3)
            .frame(maxWidth: .maximumContentWidth)
            .padding(20)
        }
        .presentationDetents([.medium])
        .interactiveDismissDisabled()
    }
}

private struct NotificationPromptContent: View {
    let iconSize: CGFloat
    let title: LocalizedStringResource?
    let message: LocalizedStringResource

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "app.badge")
                .font(.system(size: iconSize))
                .symbolRenderingMode(.multicolor)
                .foregroundStyle(.tint)

            NotificationPromptText(title: title, message: message)
        }
        .frame(maxWidth: .maximumContentWidth)
        .frame(maxWidth: .infinity)
        .padding([.top, .horizontal], 20)
    }
}

private struct NotificationPromptText: View {
    let title: LocalizedStringResource?
    let message: LocalizedStringResource

    var body: some View {
        VStack(spacing: 8) {
            if let title {
                Text(title)
                    .font(.title)
                    .fontWeight(.bold)

                Text(message)
                    .font(.title3)
                    .foregroundStyle(.secondary)
            } else {
                Text(message)
                    .font(.title2)
                    .fontWeight(.semibold)
            }
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
    }
}

private extension CGFloat {
    static let maximumContentWidth: CGFloat = 360
}

#Preview("Title and message") {
    @Previewable @State var isPresented = true

    Color.clear
        .sheet(isPresented: $isPresented) {
            NotificationPromptView(
                title: "Notifications",
                message: "Enable notifications to get updated when games are released.",
                accept: {},
                deny: {}
            )
        }
}

#Preview("Message") {
    @Previewable @State var isPresented = true

    Color.clear
        .sheet(isPresented: $isPresented) {
            NotificationPromptView(
                message: "Get notified when new episodes and movies are released.",
                accept: {},
                deny: {}
            )
        }
}
