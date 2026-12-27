import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepOptions: Hashable, Sendable, JSON.Coded {
        @Named("NextAttemptDelaySeconds")
        public var nextAttemptDelaySeconds: Int32?

        public init(nextAttemptDelaySeconds: Int32? = nil) {
            self.nextAttemptDelaySeconds = nextAttemptDelaySeconds
        }
    }
}
