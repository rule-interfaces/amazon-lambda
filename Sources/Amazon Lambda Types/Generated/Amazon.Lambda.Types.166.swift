import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepFailedDetails: Hashable, Sendable, JSON.Coded {
        @Named("Error")
        public var error: Amazon.Lambda.EventError
        @Named("RetryDetails")
        public var retryDetails: Amazon.Lambda.RetryDetails

        public init(error: Amazon.Lambda.EventError, retryDetails: Amazon.Lambda.RetryDetails) {
            self.error = error
            self.retryDetails = retryDetails
        }
    }
}
