import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventResult: Hashable, Sendable, JSON.Coded {
        @Named("Payload")
        public var payload: String?
        @Named("Truncated")
        public var truncated: Bool?

        public init(payload: String? = nil, truncated: Bool? = nil) {
            self.payload = payload
            self.truncated = truncated
        }
    }
}

extension Amazon.Lambda.EventResult: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "payload": payload.map { _ in "hidden" } as Any,
                "truncated": truncated as Any,
            ],
            displayStyle: .struct
        )
    }
}
