import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCapacityProviderResponse: Hashable, Sendable, JSON.Coded {
        @Named("CapacityProvider")
        public var capacityProvider: Amazon.Lambda.CapacityProvider

        public init(capacityProvider: Amazon.Lambda.CapacityProvider) {
            self.capacityProvider = capacityProvider
        }
    }
}
