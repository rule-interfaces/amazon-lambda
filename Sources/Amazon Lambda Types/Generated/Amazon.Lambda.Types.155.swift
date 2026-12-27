import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionStartedDetails: Hashable, Sendable, JSON.Coded {
        @Named("Input")
        public var input: Amazon.Lambda.EventInput
        @Named("ExecutionTimeout")
        public var executionTimeout: Int32

        public init(input: Amazon.Lambda.EventInput, executionTimeout: Int32) {
            self.input = input
            self.executionTimeout = executionTimeout
        }
    }
}
