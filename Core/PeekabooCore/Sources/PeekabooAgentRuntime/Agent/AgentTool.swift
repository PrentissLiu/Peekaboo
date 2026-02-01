import Foundation

/// Enumeration of all available agent tools (legacy - will be removed)
@available(macOS 13.3, *)
public enum LegacyAgentTool: String, CaseIterable, Sendable {
    // Vision tools
    case see
    case screenshot
    case windowCapture = "window_capture"

    // UI Automation tools
    case click
    case type
    case scroll
    case press
    case hotkey

    // Screen and space tools
    case listSpaces = "list_spaces"
    case listScreens = "list_screens"
    case switchSpace = "switch_space"
    case moveWindowToSpace = "move_window_to_space"

    // Application tools
    case listApps = "list_apps"
    case launchApp = "launch_app"

    // Menu tools
    case menuClick = "menu_click"
    case listMenus = "list_menus"

    // Dialog tools
    case dialogClick = "dialog_click"
    case dialogInput = "dialog_input"

    // Dock tools
    case dockClick = "dock_click"
    case listDock = "list_dock"

    // Shell tool
    case shell

    // Utility tools
    case wait

    /// The string identifier used for tool calls
    public var toolName: String {
        self.rawValue
    }

    /// Initialize from a tool name string
    public init?(toolName: String) {
        self.init(rawValue: toolName)
    }

    /// Get a human-readable display name
    public var displayName: String {
        switch self {
        case .see: return "See"
        case .screenshot: return "Screenshot"
        case .windowCapture: return "Window Capture"
        case .click: return "Click"
        case .type: return "Type"
        case .scroll: return "Scroll"
        case .press: return "Press"
        case .hotkey: return "Hotkey"
        case .listSpaces: return "List Spaces"
        case .listScreens: return "List Screens"
        case .switchSpace: return "Switch Space"
        case .moveWindowToSpace: return "Move Window to Space"
        case .listApps: return "List Apps"
        case .launchApp: return "Launch App"
        case .menuClick: return "Menu Click"
        case .listMenus: return "List Menus"
        case .dialogClick: return "Dialog Click"
        case .dialogInput: return "Dialog Input"
        case .dockClick: return "Dock Click"
        case .listDock: return "List Dock"
        case .shell: return "Shell"
        case .wait: return "Wait"
        }
    }

    /// Get the tool category
    public var category: ToolCategory {
        switch self {
        case .see, .screenshot, .windowCapture:
            return .vision
        case .click, .type, .scroll, .press, .hotkey:
            return .automation
        case .listSpaces, .listScreens, .switchSpace, .moveWindowToSpace:
            return .window
        case .listApps, .launchApp:
            return .app
        case .menuClick, .listMenus, .dialogClick, .dialogInput:
            return .menu
        case .dockClick, .listDock:
            return .system
        case .shell:
            return .system
        case .wait:
            return .system
        }
    }
}
