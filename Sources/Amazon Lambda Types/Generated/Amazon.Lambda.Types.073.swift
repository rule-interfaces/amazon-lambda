import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityProviderVpcConfig: Hashable, Sendable, JSON.Coded {
        @Named("SubnetIds")
        public var subnetIds: [String]
        @Named("SecurityGroupIds")
        public var securityGroupIds: [String]

        public init(subnetIds: [String], securityGroupIds: [String]) {
            self.subnetIds = subnetIds
            self.securityGroupIds = securityGroupIds
        }
    }
}
