import Commander

@available(macOS 13.3, *)
extension PermissionsCommand.StatusSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature()
    }
}

@available(macOS 13.3, *)
extension PermissionsCommand.GrantSubcommand: CommanderSignatureProviding {
    static func commanderSignature() -> CommandSignature {
        CommandSignature()
    }
}
