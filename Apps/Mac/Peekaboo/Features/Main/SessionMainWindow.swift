import Combine
import PeekabooCore
import SwiftUI

struct SessionMainWindow: View {
    @EnvironmentObject private var sessionStore: SessionStore
    @EnvironmentObject private var agent: PeekabooAgent

    @State private var selectedSessionId: String?
    @State private var searchText = ""

    var body: some View {
        NavigationSplitView {
            SessionSidebar(
                selectedSessionId: self.$selectedSessionId,
                searchText: self.$searchText)
                .navigationSplitViewColumnWidth(min: 200, ideal: 250, max: 300)
        } detail: {
            SessionDetailContainer(selectedSessionId: self.selectedSessionId)
                .toolbar(removing: .sidebarToggle)
        }
        .navigationTitle("Peekaboo Sessions")
        .onAppear {
            self.selectedSessionId = self.sessionStore.currentSession?.id
        }
        .onChange(of: self.sessionStore.currentSession?.id) { _, newId in
            self.selectedSessionId = newId
        }
    }
}

// MARK: - Session Detail Container

struct SessionDetailContainer: View {
    @EnvironmentObject private var sessionStore: SessionStore
    @EnvironmentObject private var agent: PeekabooAgent

    let selectedSessionId: String?

    var body: some View {
        if let sessionId = selectedSessionId,
           let session = sessionStore.sessions.first(where: { $0.id == sessionId })
        {
            SessionChatView(session: session)
        } else if let currentSession = sessionStore.currentSession {
            SessionChatView(session: currentSession)
        } else {
            EmptySessionView()
        }
    }
}

#Preview {
    let settings = PeekabooSettings()
    SessionMainWindow()
        .environmentObject(SessionStore())
        .environmentObject(PeekabooAgent(settings: settings, sessionStore: SessionStore()))
        .environmentObject(Permissions())
}
