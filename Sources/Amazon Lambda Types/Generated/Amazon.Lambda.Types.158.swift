import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionTimedOutDetails: Hashable, Sendable, JSON.Coded {
        @Named("Error")
        public var error: Amazon.Lambda.EventError?

        public init(error: Amazon.Lambda.EventError? = nil) {
            self.error = error
        }
    }
}
