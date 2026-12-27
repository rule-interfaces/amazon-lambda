import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProvisionedConcurrencyConfigsResponse: Hashable, Sendable, JSON.Coded {
        @Named("ProvisionedConcurrencyConfigs")
        public var provisionedConcurrencyConfigs: [Amazon.Lambda.ProvisionedConcurrencyConfigListItem]?
        @Named("NextMarker")
        public var nextMarker: String?

        public init(provisionedConcurrencyConfigs: [Amazon.Lambda.ProvisionedConcurrencyConfigListItem]? = nil, nextMarker: String? = nil) {
            self.provisionedConcurrencyConfigs = provisionedConcurrencyConfigs
            self.nextMarker = nextMarker
        }
    }
}
