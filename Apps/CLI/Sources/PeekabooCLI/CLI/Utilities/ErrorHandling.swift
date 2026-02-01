import Foundation
import PeekabooCore
import PeekabooFoundation

// MARK: - Common Error Handling

@available(macOS 13.3, *)
private func emitError(
    message: String,
    code: ErrorCode,
    jsonOutput: Bool,
    logger: Logger,
    prefix: String = "❌"
) {
    if jsonOutput {
        let response = JSONResponse(
            success: false,
            error: ErrorInfo(
                message: message,
                code: code
            )
        )
        outputJSON(response, logger: logger)
    } else {
        print("\(prefix) \(message)")
    }
}

// ApplicationError has been replaced by PeekabooError
// Callers should use handleGenericError instead

@available(macOS 13.3, *)
func handleGenericError(_ error: any Error, jsonOutput: Bool, logger: Logger) {
    emitError(
        message: error.localizedDescription,
        code: .UNKNOWN_ERROR,
        jsonOutput: jsonOutput,
        logger: logger
    )
}

@available(macOS 13.3, *)
func handleValidationError(_ error: any Error, jsonOutput: Bool, logger: Logger) {
    emitError(
        message: error.localizedDescription,
        code: .VALIDATION_ERROR,
        jsonOutput: jsonOutput,
        logger: logger
    )
}
