import Commander
import Dispatch
import Foundation

// MARK: - Runtime Command Protocol

fileprivate final class Box<T> {
    var value: T

    init(_ value: T) {
        self.value = value
    }
}

/// Protocol for commands that accept runtime context injection.
/// Commands conforming to this protocol receive a `CommandRuntime` instance
/// containing logger, services, and configuration instead of accessing singletons.
@available(macOS 13.3, *)
protocol AsyncRuntimeCommand: ParsableCommand {
    /// Run the command with injected runtime context.
    @MainActor
    mutating func run(using runtime: CommandRuntime) async throws
}

@available(macOS 13.3, *)
extension AsyncRuntimeCommand {
    /// Default synchronous run() implementation that builds the runtime context
    /// and executes the async implementation on the main actor.
    mutating func run() throws {
        let commandBox = Box(self)
        let errorBox = Box<(any Error)?>(nil)
        let semaphore = DispatchSemaphore(value: 0)

        Task { @MainActor in
            do {
                let runtime = await CommandRuntime.makeDefaultAsync()
                var commandCopy = commandBox.value
                try await commandCopy.run(using: runtime)
                commandBox.value = commandCopy
            } catch {
                errorBox.value = error
            }
            semaphore.signal()
        }

        semaphore.wait()
        self = commandBox.value
        if let error = errorBox.value {
            throw error
        }
    }
}
