public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct CodeSigningConfigs: Sendable {
        package let contract: AmazonLambdaContracts.API
    }
}

extension Amazon.Lambda.Path {
    public var codeSigningConfigs: Amazon.Lambda.Path.CodeSigningConfigs { .init(contract: contract) }
}

extension Amazon.Lambda.Path.CodeSigningConfigs {
    public func listCodeSigningConfigs(marker: String? = nil, maxItems: Int32? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListCodeSigningConfigsResponse {
        try await self.contract.codeSigningConfigs.listCodeSigningConfigs(AmazonLambdaContracts.API.CodeSigningConfigs.Request.ListCodeSigningConfigsQuery(marker: marker, maxItems: maxItems))
    }

    public func createCodeSigningConfig(
        allowedPublishers: Amazon.Lambda.AllowedPublishers,
        description: String? = nil,
        codeSigningPolicies: Amazon.Lambda.CodeSigningPolicies? = nil,
        tags: [String: String]? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.CreateCodeSigningConfigResponse {
        try await self.contract.codeSigningConfigs.createCodeSigningConfig(
            AmazonLambdaContracts.API.CodeSigningConfigs.Request.CreateCodeSigningConfig(
                allowedPublishers: allowedPublishers,
                description: description,
                codeSigningPolicies: codeSigningPolicies,
                tags: tags
            )
        )
    }
}
