import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("AliasArn")
        public var aliasArn: String?
        @Named("Name")
        public var name: String?
        @Named("FunctionVersion")
        public var functionVersion: String?
        @Named("Description")
        public var description: String?
        @Named("RoutingConfig")
        public var routingConfig: Amazon.Lambda.AliasRoutingConfiguration?
        @Named("RevisionId")
        public var revisionId: String?

        public init(
            aliasArn: String? = nil,
            name: String? = nil,
            functionVersion: String? = nil,
            description: String? = nil,
            routingConfig: Amazon.Lambda.AliasRoutingConfiguration? = nil,
            revisionId: String? = nil
        ) {
            self.aliasArn = aliasArn
            self.name = name
            self.functionVersion = functionVersion
            self.description = description
            self.routingConfig = routingConfig
            self.revisionId = revisionId
        }
    }
}
