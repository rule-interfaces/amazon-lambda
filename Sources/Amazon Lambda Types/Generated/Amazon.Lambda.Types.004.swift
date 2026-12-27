import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLayerVersionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("LayerVersions")
        public var layerVersions: [Amazon.Lambda.LayerVersionsListItem]?

        public init(nextMarker: String? = nil, layerVersions: [Amazon.Lambda.LayerVersionsListItem]? = nil) {
            self.nextMarker = nextMarker
            self.layerVersions = layerVersions
        }
    }
}
