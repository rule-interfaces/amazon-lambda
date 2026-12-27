public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct CodeSigningConfigArn: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let codeSigningConfigArn: String
    }
}

extension Amazon.Lambda.Path {
    public func codeSigningConfigArn(_ codeSigningConfigArn: String) -> Amazon.Lambda.Path.CodeSigningConfigArn { .init(contract: contract, codeSigningConfigArn: codeSigningConfigArn) }
}

extension Amazon.Lambda.Path.CodeSigningConfigArn {
    public func getCodeSigningConfig() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetCodeSigningConfigResponse {
        try await self.contract.codeSigningConfigs.getCodeSigningConfig(codeSigningConfigArn: self.codeSigningConfigArn)
    }

    public func updateCodeSigningConfig(
        description: String? = nil,
        allowedPublishers: Amazon.Lambda.AllowedPublishers? = nil,
        codeSigningPolicies: Amazon.Lambda.CodeSigningPolicies? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.UpdateCodeSigningConfigResponse {
        try await self.contract.codeSigningConfigs.updateCodeSigningConfig(
            codeSigningConfigArn: self.codeSigningConfigArn,
            AmazonLambdaContracts.API.CodeSigningConfigs.Request.UpdateCodeSigningConfig(description: description, allowedPublishers: allowedPublishers, codeSigningPolicies: codeSigningPolicies)
        )
    }

    public func deleteCodeSigningConfig() async throws(Amazon.Lambda.Failure) { try await self.contract.codeSigningConfigs.deleteCodeSigningConfig(codeSigningConfigArn: self.codeSigningConfigArn) }
}
