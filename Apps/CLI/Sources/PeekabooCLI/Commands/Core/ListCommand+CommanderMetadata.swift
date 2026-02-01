import Commander

@available(macOS 13.3, *)
extension ListCommand.WindowsSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(
            options: [
                .commandOption(
                    "app",
                    help: "Target application name, bundle ID, or 'PID:12345'",
                    long: "app"
                ),
                .commandOption(
                    "pid",
                    help: "Target application by process ID",
                    long: "pid"
                ),
                .commandOption(
                    "includeDetails",
                    help: "Additional details (comma-separated: off_screen,bounds,ids)",
                    long: "include-details"
                ),
            ]
        )
    }
}

@available(macOS 13.3, *)
extension ListCommand.AppsSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature()
    }
}

@available(macOS 13.3, *)
extension ListCommand.MenuBarSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature()
    }
}

@available(macOS 13.3, *)
extension ListCommand.ScreensSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature()
    }
}

@available(macOS 13.3, *)
extension ListCommand.PermissionsSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature()
    }
}
