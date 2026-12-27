public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.CodeSigningConfigArn {
    public struct Functions: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let codeSigningConfigArn: String
    }
}

extension Amazon.Lambda.Path.CodeSigningConfigArn {
    public var functions: Amazon.Lambda.Path.CodeSigningConfigArn.Functions { .init(contract: contract, codeSigningConfigArn: codeSigningConfigArn) }
}

extension Amazon.Lambda.Path.CodeSigningConfigArn.Functions {
    public func listFunctionsByCodeSigningConfig(marker: String? = nil, maxItems: Int32? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListFunctionsByCodeSigningConfigResponse {
        try await self.contract.codeSigningConfigs.functions.listFunctionsByCodeSigningConfig(
            codeSigningConfigArn: self.codeSigningConfigArn,
            AmazonLambdaContracts.API.CodeSigningConfigs.Functions.Request.ListFunctionsByCodeSigningConfigQuery(marker: marker, maxItems: maxItems)
        )
    }
}
