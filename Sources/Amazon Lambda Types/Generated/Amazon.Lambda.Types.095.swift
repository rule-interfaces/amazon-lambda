import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceAccessConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Amazon.Lambda.SourceAccessConfiguration.TypeValue?
        @Named("URI")
        public var uri: String?

        public init(type: Amazon.Lambda.SourceAccessConfiguration.TypeValue? = nil, uri: String? = nil) {
            self.type = type
            self.uri = uri
        }
    }
}

extension Amazon.Lambda.SourceAccessConfiguration.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASIC_AUTH": .basicAuth
            case "VPC_SUBNET": .vpcSubnet
            case "VPC_SECURITY_GROUP": .vpcSecurityGroup
            case "SASL_SCRAM_512_AUTH": .saslScram512Auth
            case "SASL_SCRAM_256_AUTH": .saslScram256Auth
            case "VIRTUAL_HOST": .virtualHost
            case "CLIENT_CERTIFICATE_TLS_AUTH": .clientCertificateTlsAuth
            case "SERVER_ROOT_CA_CERTIFICATE": .serverRootCaCertificate
            case "OAUTHBEARER_AUTH": .oauthbearerAuth
            case "OAUTHBEARER_SCOPE": .oauthbearerScope
            case "OAUTHBEARER_AUDIENCE": .oauthbearerAudience
            case "OAUTHBEARER_LOGICAL_CLUSTER": .oauthbearerLogicalCluster
            case "OAUTHBEARER_IDENTITY_POOL": .oauthbearerIdentityPool
            case "IAM_AUTH": .iamAuth
            case "IAM_OAUTHBEARER_AUTH": .iamOauthbearerAuth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicAuth: "BASIC_AUTH"
        case .vpcSubnet: "VPC_SUBNET"
        case .vpcSecurityGroup: "VPC_SECURITY_GROUP"
        case .saslScram512Auth: "SASL_SCRAM_512_AUTH"
        case .saslScram256Auth: "SASL_SCRAM_256_AUTH"
        case .virtualHost: "VIRTUAL_HOST"
        case .clientCertificateTlsAuth: "CLIENT_CERTIFICATE_TLS_AUTH"
        case .serverRootCaCertificate: "SERVER_ROOT_CA_CERTIFICATE"
        case .oauthbearerAuth: "OAUTHBEARER_AUTH"
        case .oauthbearerScope: "OAUTHBEARER_SCOPE"
        case .oauthbearerAudience: "OAUTHBEARER_AUDIENCE"
        case .oauthbearerLogicalCluster: "OAUTHBEARER_LOGICAL_CLUSTER"
        case .oauthbearerIdentityPool: "OAUTHBEARER_IDENTITY_POOL"
        case .iamAuth: "IAM_AUTH"
        case .iamOauthbearerAuth: "IAM_OAUTHBEARER_AUTH"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.SourceAccessConfiguration {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicAuth
        case vpcSubnet
        case vpcSecurityGroup
        case saslScram512Auth
        case saslScram256Auth
        case virtualHost
        case clientCertificateTlsAuth
        case serverRootCaCertificate
        case oauthbearerAuth
        case oauthbearerScope
        case oauthbearerAudience
        case oauthbearerLogicalCluster
        case oauthbearerIdentityPool
        case iamAuth
        case iamOauthbearerAuth
        case other(String)
    }
}
