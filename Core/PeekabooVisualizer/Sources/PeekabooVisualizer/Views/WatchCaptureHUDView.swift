//
//  WatchCaptureHUDView.swift
//  Peekaboo
//

import SwiftUI

struct WatchCaptureHUDView: View {
    enum Constants {
        static let timelineSegments = 5
    }

    let sequence: Int
    @State private var pulse = false

    private var activeSegment: Int { self.sequence % Constants.timelineSegments }

    var body: some View {
        ZStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.black.opacity(0.35))
                .background(.regularMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(
                            LinearGradient(
                                colors: [.pink.opacity(0.5), .purple.opacity(0.4)],
                                startPoint: .leading,
                                endPoint: .trailing),
                            lineWidth: 1.5))

            HStack(spacing: 16) {
                Circle()
                    .fill(Color.pink.opacity(0.7))
                    .frame(width: 18, height: 18)
                    .scaleEffect(self.pulse ? 1.25 : 0.85)
                    .animation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true), value: self.pulse)

                VStack(alignment: .leading, spacing: 6) {
                    Text("Change-aware capture running")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.white)
                    Text("Timeline lights up whenever frames are kept")
                        .font(.system(size: 11))
                        .foregroundStyle(.white.opacity(0.8))

                    WatchTimelineView(activeIndex: self.activeSegment, totalSegments: Constants.timelineSegments)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text("watch")
                        .font(.system(size: 11, weight: .semibold, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.8))
                    ProgressView()
                        .progressViewStyle(.circular)
                        .tint(.white)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 14)
        }
        .frame(width: 340, height: 70)
        .onAppear {
            self.pulse = true
        }
    }
}

struct WatchTimelineView: View {
    let activeIndex: Int
    let totalSegments: Int

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<max(totalSegments, 0), id: \.self) { index in
                Capsule()
                    .fill(index == activeIndex ? Color.pink.opacity(0.85) : Color.white.opacity(0.25))
                    .frame(width: 10, height: 4)
            }
        }
    }
}
