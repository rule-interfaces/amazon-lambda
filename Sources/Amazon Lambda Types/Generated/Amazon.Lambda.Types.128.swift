import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvokeWithResponseStreamCompleteEvent: Hashable, Sendable, JSON.Coded {
        @Named("ErrorCode")
        public var errorCode: String?
        @Named("ErrorDetails")
        public var errorDetails: String?
        @Named("LogResult")
        public var logResult: String?

        public init(errorCode: String? = nil, errorDetails: String? = nil, logResult: String? = nil) {
            self.errorCode = errorCode
            self.errorDetails = errorDetails
            self.logResult = logResult
        }
    }
}
