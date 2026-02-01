import Commander
import Foundation

@available(macOS 13.3, *)
@MainActor
@available(macOS 13.3, *)
struct SleepCommand: OutputFormattable, RuntimeOptionsConfigurable {
    static var commandDescription: CommandDescription {
        MainActorCommandDescription.describe {
            CommandDescription(
                commandName: "sleep",
                abstract: "Pause execution for a specified duration",
                showHelpOnEmptyInvocation: true
            )
        }
    }

    @Argument(help: "Duration to sleep in milliseconds")
    var duration: Int
    @RuntimeStorage private var runtime: CommandRuntime?
    var runtimeOptions = CommandRuntimeOptions()

    private var resolvedRuntime: CommandRuntime {
        guard let runtime else {
            preconditionFailure("CommandRuntime must be configured before accessing runtime resources")
        }
        return runtime
    }

    private var configuration: CommandRuntime.Configuration {
        if let runtime {
            return runtime.configuration
        }
        // Unit tests exercise parsing without injecting a runtime; fall back to parsed flags.
        return self.runtimeOptions.makeConfiguration()
    }

    private var logger: Logger { self.resolvedRuntime.logger }
    var outputLogger: Logger { self.logger }
    var jsonOutput: Bool { self.configuration.jsonOutput }

    @MainActor
    mutating func run(using runtime: CommandRuntime) async throws {
        self.runtime = runtime
        let startTime = Date()
        self.logger.setJsonOutputMode(self.jsonOutput)

        guard self.duration > 0 else {
            let error = ValidationError("Duration must be positive")
            if self.jsonOutput {
                outputError(message: error.localizedDescription, code: .INVALID_ARGUMENT, logger: self.outputLogger)
            } else {
                var stderrStream = FileHandleTextOutputStream(FileHandle.standardError)
                print("Error: \(error.localizedDescription)", to: &stderrStream)
            }
            throw ExitCode.failure
        }

        try await Task.sleep(nanoseconds: UInt64(self.duration) * 1_000_000)

        let actualDuration = Date().timeIntervalSince(startTime) * 1000
        let result = SleepResult(success: true, requested_duration: duration, actual_duration: Int(actualDuration))
        output(result) {
            let seconds = Double(duration) / 1000.0
            print("✅ Paused for \(seconds)s")
        }
    }
}

@available(macOS 13.3, *)
struct SleepResult: Codable {
    let success: Bool
    let requested_duration: Int
    let actual_duration: Int
}

@MainActor
@available(macOS 13.3, *)
extension SleepCommand: ParsableCommand {}
@available(macOS 13.3, *)
extension SleepCommand: AsyncRuntimeCommand {}

@MainActor
@available(macOS 13.3, *)
extension SleepCommand: CommanderBindableCommand {
    mutating func applyCommanderValues(_ values: CommanderBindableValues) throws {
        self.duration = try values.decodePositional(0, label: "duration", as: Int.self)
    }
}
