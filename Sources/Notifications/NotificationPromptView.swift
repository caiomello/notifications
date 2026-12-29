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
        VStack(spacing: .zero) {
            ScrollView {
                VStack(spacing: 20) {
                    Image(systemName: "app.badge")
                        .font(.system(size: 128))
                        .symbolRenderingMode(.multicolor)
                        .foregroundStyle(.tint)

                    NotificationPromptText(title: title, message: message)
                }
                .padding(.vertical, 20)
                .contentMargins(for: .container, edges: .horizontal)
            }
            .scrollBounceBehavior(.basedOnSize)

            VStack(spacing: 20) {
                Button(action: accept) {
                    Text("Enable Notifications")
                        .font(.headline)
                        .foregroundStyle(.black)
                        .frame(maxWidth: .infinity, minHeight: 44)
                }
                .buttonStyle(.glassProminent)

                Button("Not Now", action: deny)
                    .buttonStyle(.glass)
            }
            .padding(.vertical, 20)
            .contentMargins(for: .container, edges: .horizontal)
        }
        .interactiveDismissDisabled()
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
