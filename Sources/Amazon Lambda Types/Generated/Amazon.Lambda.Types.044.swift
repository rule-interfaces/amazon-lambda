import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityProviderConfig: Hashable, Sendable, JSON.Coded {
        @Named("LambdaManagedInstancesCapacityProviderConfig")
        public var lambdaManagedInstancesCapacityProviderConfig: Amazon.Lambda.LambdaManagedInstancesCapacityProviderConfig

        public init(lambdaManagedInstancesCapacityProviderConfig: Amazon.Lambda.LambdaManagedInstancesCapacityProviderConfig) {
            self.lambdaManagedInstancesCapacityProviderConfig = lambdaManagedInstancesCapacityProviderConfig
        }
    }
}
