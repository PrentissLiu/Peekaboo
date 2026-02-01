import Commander

@available(macOS 13.3, *)
extension ConfigCommand.InitCommand: AsyncRuntimeCommand {}
@MainActor
@available(macOS 13.3, *)
extension ConfigCommand.InitCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        self.force = values.flag("force")
        if let timeout = values.singleOption("timeout"), let seconds = Double(timeout) {
            self.timeoutSeconds = seconds
        }
    }
}

@available(macOS 13.3, *)
extension ConfigCommand.ShowCommand: AsyncRuntimeCommand {}
@MainActor
@available(macOS 13.3, *)
extension ConfigCommand.ShowCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        self.effective = values.flag("effective")
        if let timeout = values.singleOption("timeout"), let seconds = Double(timeout) {
            self.timeoutSeconds = seconds
        }
    }
}

@available(macOS 13.3, *)
extension ConfigCommand.EditCommand: AsyncRuntimeCommand {}
@MainActor
@available(macOS 13.3, *)
extension ConfigCommand.EditCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        self.editor = values.singleOption("editor")
        self.printPath = values.flag("print-path")
    }
}

@available(macOS 13.3, *)
extension ConfigCommand.ValidateCommand: AsyncRuntimeCommand {}
@MainActor
@available(macOS 13.3, *)
extension ConfigCommand.ValidateCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        _ = values
    }
}

@available(macOS 13.3, *)
extension ConfigCommand.AddCommand: AsyncRuntimeCommand {}
@MainActor
@available(macOS 13.3, *)
extension ConfigCommand.AddCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        self.provider = try values.decodePositional(0, label: "provider")
        self.secret = try values.decodePositional(1, label: "secret")
        if let timeout = values.singleOption("timeout"), let seconds = Double(timeout) {
            self.timeoutSeconds = seconds
        }
    }
}

@available(macOS 13.3, *)
extension ConfigCommand.LoginCommand: AsyncRuntimeCommand {}
@MainActor
@available(macOS 13.3, *)
extension ConfigCommand.LoginCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        self.provider = try values.decodePositional(0, label: "provider")
        if let timeout = values.singleOption("timeout"), let seconds = Double(timeout) {
            self.timeoutSeconds = seconds
        }
        self.noBrowser = values.flag("no-browser")
    }
}

@available(macOS 13.3, *)
extension ConfigCommand.SetCredentialCommand: AsyncRuntimeCommand {}
@MainActor
@available(macOS 13.3, *)
extension ConfigCommand.SetCredentialCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        self.key = try values.decodePositional(0, label: "key")
        self.value = try values.decodePositional(1, label: "value")
    }
}

@available(macOS 13.3, *)
extension ConfigCommand.AddProviderCommand: AsyncRuntimeCommand {}
@MainActor
@available(macOS 13.3, *)
extension ConfigCommand.AddProviderCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        self.providerId = try values.decodePositional(0, label: "providerId")
        self.type = try values.requireOption("type", as: String.self)
        self.name = try values.requireOption("name", as: String.self)
        self.baseUrl = try values.requireOption("baseUrl", as: String.self)
        self.apiKey = try values.requireOption("apiKey", as: String.self)
        self.description = values.singleOption("description")
        self.headers = values.singleOption("headers")
        self.force = values.flag("force")
        self.dryRun = values.flag("dry-run")
    }
}

@available(macOS 13.3, *)
extension ConfigCommand.ListProvidersCommand: AsyncRuntimeCommand {}
@MainActor
@available(macOS 13.3, *)
extension ConfigCommand.ListProvidersCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        _ = values
    }
}

@available(macOS 13.3, *)
extension ConfigCommand.TestProviderCommand: AsyncRuntimeCommand {}
@MainActor
@available(macOS 13.3, *)
extension ConfigCommand.TestProviderCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        self.providerId = try values.decodePositional(0, label: "providerId")
    }
}

@available(macOS 13.3, *)
extension ConfigCommand.RemoveProviderCommand: AsyncRuntimeCommand {}
@MainActor
@available(macOS 13.3, *)
extension ConfigCommand.RemoveProviderCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        self.providerId = try values.decodePositional(0, label: "providerId")
        self.force = values.flag("force")
        self.dryRun = values.flag("dry-run")
    }
}

@available(macOS 13.3, *)
extension ConfigCommand.ModelsProviderCommand: AsyncRuntimeCommand {}
@MainActor
@available(macOS 13.3, *)
extension ConfigCommand.ModelsProviderCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        self.providerId = try values.decodePositional(0, label: "providerId")
        self.discover = values.flag("discover")
        self.save = values.flag("save")
    }
}
