import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepSucceededDetails: Hashable, Sendable, JSON.Coded {
        @Named("Result")
        public var result: Amazon.Lambda.EventResult
        @Named("RetryDetails")
        public var retryDetails: Amazon.Lambda.RetryDetails

        public init(result: Amazon.Lambda.EventResult, retryDetails: Amazon.Lambda.RetryDetails) {
            self.result = result
            self.retryDetails = retryDetails
        }
    }
}
