import Commander

@MainActor
@available(macOS 13.3, *)
private enum WindowCommandSignatures {
    static let windowOptions = WindowIdentificationOptions.commanderSignature()
    static let focusOptions = FocusCommandOptions.commanderSignature()
}

@available(macOS 13.3, *)
extension WindowCommand.CloseSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(optionGroups: [WindowCommandSignatures.windowOptions])
    }
}

@available(macOS 13.3, *)
extension WindowCommand.MinimizeSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(optionGroups: [WindowCommandSignatures.windowOptions])
    }
}

@available(macOS 13.3, *)
extension WindowCommand.MaximizeSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(optionGroups: [WindowCommandSignatures.windowOptions])
    }
}

@available(macOS 13.3, *)
extension WindowCommand.MoveSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(
            options: [
                .commandOption("x", help: "New X coordinate", long: "x", short: "x"),
                .commandOption("y", help: "New Y coordinate", long: "y", short: "y"),
            ],
            optionGroups: [WindowCommandSignatures.windowOptions]
        )
    }
}

@available(macOS 13.3, *)
extension WindowCommand.ResizeSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(
            options: [
                .commandOption("width", help: "New width", long: "width"),
                .commandOption("height", help: "New height", long: "height"),
            ],
            optionGroups: [WindowCommandSignatures.windowOptions]
        )
    }
}

@available(macOS 13.3, *)
extension WindowCommand.SetBoundsSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(
            options: [
                .commandOption("x", help: "New X coordinate", long: "x", short: "x"),
                .commandOption("y", help: "New Y coordinate", long: "y", short: "y"),
                .commandOption("width", help: "New width", long: "width"),
                .commandOption("height", help: "New height", long: "height"),
            ],
            optionGroups: [WindowCommandSignatures.windowOptions]
        )
    }
}

@available(macOS 13.3, *)
extension WindowCommand.FocusSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(
            flags: [
                .commandFlag(
                    "verify",
                    help: "Verify the window is focused after the action",
                    long: "verify"
                ),
            ],
            optionGroups: [WindowCommandSignatures.windowOptions, WindowCommandSignatures.focusOptions]
        )
    }
}

@available(macOS 13.3, *)
extension WindowCommand.WindowListSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(
            options: [
                .commandOption("app", help: "Target application", long: "app"),
                .commandOption("pid", help: "Target application by process ID", long: "pid"),
            ]
        )
    }
}
