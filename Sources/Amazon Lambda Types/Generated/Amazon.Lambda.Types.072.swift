import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCapacityProvidersResponse: Hashable, Sendable, JSON.Coded {
        @Named("CapacityProviders")
        public var capacityProviders: [Amazon.Lambda.CapacityProvider]
        @Named("NextMarker")
        public var nextMarker: String?

        public init(capacityProviders: [Amazon.Lambda.CapacityProvider], nextMarker: String? = nil) {
            self.capacityProviders = capacityProviders
            self.nextMarker = nextMarker
        }
    }
}
