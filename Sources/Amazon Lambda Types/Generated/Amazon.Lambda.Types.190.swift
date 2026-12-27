import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryDetails: Hashable, Sendable, JSON.Coded {
        @Named("CurrentAttempt")
        public var currentAttempt: Int32?
        @Named("NextAttemptDelaySeconds")
        public var nextAttemptDelaySeconds: Int32?

        public init(currentAttempt: Int32? = nil, nextAttemptDelaySeconds: Int32? = nil) {
            self.currentAttempt = currentAttempt
            self.nextAttemptDelaySeconds = nextAttemptDelaySeconds
        }
    }
}
