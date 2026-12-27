import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPausedDetails: Hashable, Sendable, JSON.Coded {
        @Named("PauseRequestTimestamp")
        public var pauseRequestTimestamp: Double
        @Named("ExecutionTimeoutPaused")
        public var executionTimeoutPaused: Bool
        @Named("Reason")
        public var reason: Amazon.Lambda.EventPauseReason?

        public init(pauseRequestTimestamp: Double, executionTimeoutPaused: Bool, reason: Amazon.Lambda.EventPauseReason? = nil) {
            self.pauseRequestTimestamp = pauseRequestTimestamp
            self.executionTimeoutPaused = executionTimeoutPaused
            self.reason = reason
        }
    }
}
