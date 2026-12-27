import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallbackDetails: Hashable, Sendable, JSON.Coded {
        @Named("CallbackId")
        public var callbackId: String?
        @Named("Result")
        public var result: String?
        @Named("Error")
        public var error: Amazon.Lambda.ErrorObject?

        public init(callbackId: String? = nil, result: String? = nil, error: Amazon.Lambda.ErrorObject? = nil) {
            self.callbackId = callbackId
            self.result = result
            self.error = error
        }
    }
}

extension Amazon.Lambda.CallbackDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "callbackId": callbackId as Any,
                "result": result.map { _ in "hidden" } as Any,
                "error": error as Any,
            ],
            displayStyle: .struct
        )
    }
}
