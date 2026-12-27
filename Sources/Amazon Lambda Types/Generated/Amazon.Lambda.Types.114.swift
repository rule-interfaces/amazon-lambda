import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VpcConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("SubnetIds")
        public var subnetIds: [String]?
        @Named("SecurityGroupIds")
        public var securityGroupIds: [String]?
        @Named("VpcId")
        public var vpcId: String?
        @Named("Ipv6AllowedForDualStack")
        public var ipv6AllowedForDualStack: Bool?

        public init(subnetIds: [String]? = nil, securityGroupIds: [String]? = nil, vpcId: String? = nil, ipv6AllowedForDualStack: Bool? = nil) {
            self.subnetIds = subnetIds
            self.securityGroupIds = securityGroupIds
            self.vpcId = vpcId
            self.ipv6AllowedForDualStack = ipv6AllowedForDualStack
        }
    }
}
