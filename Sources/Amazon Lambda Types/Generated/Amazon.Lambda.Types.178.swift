import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionResumedDetails: Hashable, Sendable, JSON.Coded {
        @Named("ResumeRequestTimestamp")
        public var resumeRequestTimestamp: Double
        @Named("Reason")
        public var reason: Amazon.Lambda.EventResumeReason?

        public init(resumeRequestTimestamp: Double, reason: Amazon.Lambda.EventResumeReason? = nil) {
            self.resumeRequestTimestamp = resumeRequestTimestamp
            self.reason = reason
        }
    }
}
