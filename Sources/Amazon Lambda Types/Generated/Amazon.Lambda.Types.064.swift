import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDurableExecutionHistoryResponse: Hashable, Sendable, JSON.Coded {
        @Named("Events")
        public var events: [Amazon.Lambda.Event]
        @Named("NextMarker")
        public var nextMarker: String?

        public init(events: [Amazon.Lambda.Event], nextMarker: String? = nil) {
            self.events = events
            self.nextMarker = nextMarker
        }
    }
}
