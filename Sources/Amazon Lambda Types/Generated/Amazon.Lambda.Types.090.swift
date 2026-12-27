import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEventSourceMappingsResponse: Hashable, Sendable, JSON.Coded {
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("EventSourceMappings")
        public var eventSourceMappings: [Amazon.Lambda.EventSourceMappingConfiguration]?

        public init(nextMarker: String? = nil, eventSourceMappings: [Amazon.Lambda.EventSourceMappingConfiguration]? = nil) {
            self.nextMarker = nextMarker
            self.eventSourceMappings = eventSourceMappings
        }
    }
}
