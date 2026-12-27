import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PauseDetails: Hashable, Sendable, JSON.Coded {
        @Named("PauseRequestTimestamp")
        public var pauseRequestTimestamp: Double
        @Named("ExecutionTimeoutPaused")
        public var executionTimeoutPaused: Bool
        @Named("Reason")
        public var reason: String?

        public init(pauseRequestTimestamp: Double, executionTimeoutPaused: Bool, reason: String? = nil) {
            self.pauseRequestTimestamp = pauseRequestTimestamp
            self.executionTimeoutPaused = executionTimeoutPaused
            self.reason = reason
        }
    }
}

extension Amazon.Lambda.PauseDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "pauseRequestTimestamp": pauseRequestTimestamp as Any,
                "executionTimeoutPaused": executionTimeoutPaused as Any,
                "reason": reason.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
