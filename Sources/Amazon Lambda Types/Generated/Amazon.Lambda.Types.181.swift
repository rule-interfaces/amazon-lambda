import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepDetails: Hashable, Sendable, JSON.Coded {
        @Named("Attempt")
        public var attempt: Int32?
        @Named("NextAttemptTimestamp")
        public var nextAttemptTimestamp: Double?
        @Named("Result")
        public var result: String?
        @Named("Error")
        public var error: Amazon.Lambda.ErrorObject?

        public init(attempt: Int32? = nil, nextAttemptTimestamp: Double? = nil, result: String? = nil, error: Amazon.Lambda.ErrorObject? = nil) {
            self.attempt = attempt
            self.nextAttemptTimestamp = nextAttemptTimestamp
            self.result = result
            self.error = error
        }
    }
}

extension Amazon.Lambda.StepDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "attempt": attempt as Any,
                "nextAttemptTimestamp": nextAttemptTimestamp as Any,
                "result": result.map { _ in "hidden" } as Any,
                "error": error as Any,
            ],
            displayStyle: .struct
        )
    }
}
