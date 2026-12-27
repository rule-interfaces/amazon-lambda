import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityProviderPermissionsConfig: Hashable, Sendable, JSON.Coded {
        @Named("CapacityProviderOperatorRoleArn")
        public var capacityProviderOperatorRoleArn: String

        public init(capacityProviderOperatorRoleArn: String) {
            self.capacityProviderOperatorRoleArn = capacityProviderOperatorRoleArn
        }
    }
}
