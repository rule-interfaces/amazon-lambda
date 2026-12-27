import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChainedInvokeDetails: Hashable, Sendable, JSON.Coded {
        @Named("Result")
        public var result: String?
        @Named("Error")
        public var error: Amazon.Lambda.ErrorObject?

        public init(result: String? = nil, error: Amazon.Lambda.ErrorObject? = nil) {
            self.result = result
            self.error = error
        }
    }
}

extension Amazon.Lambda.ChainedInvokeDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "result": result.map { _ in "hidden" } as Any,
                "error": error as Any,
            ],
            displayStyle: .struct
        )
    }
}
