import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeSigningConfig: Hashable, Sendable, JSON.Coded {
        @Named("CodeSigningConfigId")
        public var codeSigningConfigId: String
        @Named("CodeSigningConfigArn")
        public var codeSigningConfigArn: String
        @Named("AllowedPublishers")
        public var allowedPublishers: Amazon.Lambda.AllowedPublishers
        @Named("CodeSigningPolicies")
        public var codeSigningPolicies: Amazon.Lambda.CodeSigningPolicies
        @Named("LastModified")
        public var lastModified: String
        @Named("Description")
        public var description: String?

        public init(
            codeSigningConfigId: String,
            codeSigningConfigArn: String,
            allowedPublishers: Amazon.Lambda.AllowedPublishers,
            codeSigningPolicies: Amazon.Lambda.CodeSigningPolicies,
            lastModified: String,
            description: String? = nil
        ) {
            self.codeSigningConfigId = codeSigningConfigId
            self.codeSigningConfigArn = codeSigningConfigArn
            self.allowedPublishers = allowedPublishers
            self.codeSigningPolicies = codeSigningPolicies
            self.lastModified = lastModified
            self.description = description
        }
    }
}
