import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventError: Hashable, Sendable, JSON.Coded {
        @Named("Payload")
        public var payload: Amazon.Lambda.ErrorObject?
        @Named("Truncated")
        public var truncated: Bool?

        public init(payload: Amazon.Lambda.ErrorObject? = nil, truncated: Bool? = nil) {
            self.payload = payload
            self.truncated = truncated
        }
    }
}
