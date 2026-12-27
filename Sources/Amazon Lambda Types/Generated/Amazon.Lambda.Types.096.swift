import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfManagedEventSource: Hashable, Sendable, JSON.Coded {
        @Named("Endpoints")
        public var endpoints: [String: [String]]?

        public init(endpoints: [String: [String]]? = nil) {
            self.endpoints = endpoints
        }
    }
}
