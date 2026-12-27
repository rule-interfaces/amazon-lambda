import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionDetails: Hashable, Sendable, JSON.Coded {
        @Named("InputPayload")
        public var inputPayload: String?

        public init(inputPayload: String? = nil) {
            self.inputPayload = inputPayload
        }
    }
}

extension Amazon.Lambda.ExecutionDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "inputPayload": inputPayload.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}
