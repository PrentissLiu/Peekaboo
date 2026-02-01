import Commander

@available(macOS 13.3, *)
extension MenuCommand.ClickSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(
            options: [
                .commandOption(
                    "item",
                    help: "Menu item to click",
                    long: "item"
                ),
                .commandOption(
                    "path",
                    help: "Menu path for nested items",
                    long: "path"
                ),
            ],
            optionGroups: [
                InteractionTargetOptions.commanderSignature(),
                FocusCommandOptions.commanderSignature(),
            ]
        )
    }
}

@available(macOS 13.3, *)
extension MenuCommand.ClickExtraSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(
            options: [
                .commandOption(
                    "title",
                    help: "Title of the menu extra",
                    long: "title"
                ),
                .commandOption(
                    "item",
                    help: "Menu item to click after opening the extra",
                    long: "item"
                ),
            ]
        )
    }
}

@available(macOS 13.3, *)
extension MenuCommand.ListSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(
            flags: [
                .commandFlag(
                    "includeDisabled",
                    help: "Include disabled menu items",
                    long: "include-disabled"
                ),
            ],
            optionGroups: [
                InteractionTargetOptions.commanderSignature(),
                FocusCommandOptions.commanderSignature(),
            ]
        )
    }
}

@available(macOS 13.3, *)
extension MenuCommand.ListAllSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature(
            flags: [
                .commandFlag(
                    "includeDisabled",
                    help: "Include disabled menu items",
                    long: "include-disabled"
                ),
                .commandFlag(
                    "includeFrames",
                    help: "Include frame data for each item",
                    long: "include-frames"
                ),
            ]
        )
    }
}
