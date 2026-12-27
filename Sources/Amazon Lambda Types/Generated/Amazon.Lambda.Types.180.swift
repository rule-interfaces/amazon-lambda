import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextDetails: Hashable, Sendable, JSON.Coded {
        @Named("ReplayChildren")
        public var replayChildren: Bool?
        @Named("Result")
        public var result: String?
        @Named("Error")
        public var error: Amazon.Lambda.ErrorObject?

        public init(replayChildren: Bool? = nil, result: String? = nil, error: Amazon.Lambda.ErrorObject? = nil) {
            self.replayChildren = replayChildren
            self.result = result
            self.error = error
        }
    }
}

extension Amazon.Lambda.ContextDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "replayChildren": replayChildren as Any,
                "result": result.map { _ in "hidden" } as Any,
                "error": error as Any,
            ],
            displayStyle: .struct
        )
    }
}
