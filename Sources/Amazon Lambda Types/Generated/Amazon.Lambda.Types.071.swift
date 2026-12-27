import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFunctionVersionsByCapacityProviderResponse: Hashable, Sendable, JSON.Coded {
        @Named("CapacityProviderArn")
        public var capacityProviderArn: String
        @Named("FunctionVersions")
        public var functionVersions: [Amazon.Lambda.FunctionVersionsByCapacityProviderListItem]
        @Named("NextMarker")
        public var nextMarker: String?

        public init(capacityProviderArn: String, functionVersions: [Amazon.Lambda.FunctionVersionsByCapacityProviderListItem], nextMarker: String? = nil) {
            self.capacityProviderArn = capacityProviderArn
            self.functionVersions = functionVersions
            self.nextMarker = nextMarker
        }
    }
}
