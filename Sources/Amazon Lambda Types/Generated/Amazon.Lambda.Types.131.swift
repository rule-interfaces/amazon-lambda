import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorObject: Hashable, Sendable, JSON.Coded {
        @Named("ErrorMessage")
        public var errorMessage: String?
        @Named("ErrorType")
        public var errorType: String?
        @Named("ErrorData")
        public var errorData: String?
        @Named("StackTrace")
        public var stackTrace: [String]?

        public init(errorMessage: String? = nil, errorType: String? = nil, errorData: String? = nil, stackTrace: [String]? = nil) {
            self.errorMessage = errorMessage
            self.errorType = errorType
            self.errorData = errorData
            self.stackTrace = stackTrace
        }
    }
}

extension Amazon.Lambda.ErrorObject: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "errorMessage": errorMessage.map { _ in "hidden" } as Any,
                "errorType": errorType.map { _ in "hidden" } as Any,
                "errorData": errorData.map { _ in "hidden" } as Any,
                "stackTrace": stackTrace.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
