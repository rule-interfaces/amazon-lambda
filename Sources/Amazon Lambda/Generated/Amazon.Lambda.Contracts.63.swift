public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct CodeSigningConfig: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var codeSigningConfig: Amazon.Lambda.Path.Function.CodeSigningConfig { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.CodeSigningConfig {
    public func getFunctionCodeSigningConfig() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetFunctionCodeSigningConfigResponse {
        try await self.contract.functions.codeSigningConfig.getFunctionCodeSigningConfig(functionName: self.functionName)
    }

    public func putFunctionCodeSigningConfig(codeSigningConfigArn: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PutFunctionCodeSigningConfigResponse {
        try await self.contract.functions.codeSigningConfig.putFunctionCodeSigningConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.CodeSigningConfig.Request.PutFunctionCodeSigningConfig(codeSigningConfigArn: codeSigningConfigArn)
        )
    }

    public func deleteFunctionCodeSigningConfig() async throws(Amazon.Lambda.Failure) {
        try await self.contract.functions.codeSigningConfig.deleteFunctionCodeSigningConfig(functionName: self.functionName)
    }
}
