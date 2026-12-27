import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionCodeLocationError: Hashable, Sendable, JSON.Coded {
        @Named("ErrorCode")
        public var errorCode: String?
        @Named("Message")
        public var message: String?

        public init(errorCode: String? = nil, message: String? = nil) {
            self.errorCode = errorCode
            self.message = message
        }
    }
}

extension Amazon.Lambda.FunctionCodeLocationError: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "errorCode": errorCode as Any,
                "message": message.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
