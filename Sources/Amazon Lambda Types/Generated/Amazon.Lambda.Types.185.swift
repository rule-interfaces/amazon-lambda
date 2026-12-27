import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KafkaSchemaRegistryAccessConfig: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Amazon.Lambda.KafkaSchemaRegistryAccessConfig.TypeValue?
        @Named("URI")
        public var uri: String?

        public init(type: Amazon.Lambda.KafkaSchemaRegistryAccessConfig.TypeValue? = nil, uri: String? = nil) {
            self.type = type
            self.uri = uri
        }
    }
}

extension Amazon.Lambda.KafkaSchemaRegistryAccessConfig.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASIC_AUTH": .basicAuth
            case "CLIENT_CERTIFICATE_TLS_AUTH": .clientCertificateTlsAuth
            case "SERVER_ROOT_CA_CERTIFICATE": .serverRootCaCertificate
            case "OAUTHBEARER_AUTH": .oauthbearerAuth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicAuth: "BASIC_AUTH"
        case .clientCertificateTlsAuth: "CLIENT_CERTIFICATE_TLS_AUTH"
        case .serverRootCaCertificate: "SERVER_ROOT_CA_CERTIFICATE"
        case .oauthbearerAuth: "OAUTHBEARER_AUTH"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.KafkaSchemaRegistryAccessConfig {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicAuth
        case clientCertificateTlsAuth
        case serverRootCaCertificate
        case oauthbearerAuth
        case other(String)
    }
}
