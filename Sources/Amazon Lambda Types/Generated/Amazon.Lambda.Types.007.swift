import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLayersResponse: Hashable, Sendable, JSON.Coded {
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("Layers")
        public var layers: [Amazon.Lambda.LayersListItem]?

        public init(nextMarker: String? = nil, layers: [Amazon.Lambda.LayersListItem]? = nil) {
            self.nextMarker = nextMarker
            self.layers = layers
        }
    }
}
