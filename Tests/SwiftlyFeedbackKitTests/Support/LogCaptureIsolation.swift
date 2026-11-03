import Testing
@testable import SwiftlyFeedbackKit

/// Gives a test sole use of `SDKLogGate` and `SDKLogger`'s testing sink, and restores both after.
///
/// Both are one value for the whole process and suites run in parallel, so `.serialized` on one
/// suite does not protect them from another. A test that captured log lines while another test
/// cleared the sink, or set `loggingEnabled = false`, saw no line at all: `ListPageFollowTests`
/// failed that way in 7 of 8 parallel `swift test` runs. Every test that installs a sink, or
/// writes `loggingEnabled` on any configuration, carries this trait. On a suite it applies per
/// test case.
struct LogCaptureIsolationTrait: TestTrait, SuiteTrait, TestScoping {
    var isRecursive: Bool { true }

    func provideScope(
        for test: Test,
        testCase: Test.Case?,
        performing function: @Sendable () async throws -> Void
    ) async throws {
        await TestScopeLock.logging.acquire()
        let savedGate = SDKLogGate.isEnabled
        do {
            try await function()
        } catch {
            SDKLogger.setTestingSink(nil)
            SDKLogGate.setEnabled(savedGate)
            await TestScopeLock.logging.release()
            throw error
        }
        SDKLogger.setTestingSink(nil)
        SDKLogGate.setEnabled(savedGate)
        await TestScopeLock.logging.release()
    }
}

extension Trait where Self == LogCaptureIsolationTrait {
    /// See ``LogCaptureIsolationTrait``.
    static var isolatedLogCapture: Self { LogCaptureIsolationTrait() }
}
