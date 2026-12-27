public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct RuntimeManagementConfig: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var runtimeManagementConfig: Amazon.Lambda.Path.Function.RuntimeManagementConfig { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.RuntimeManagementConfig {
    public func getRuntimeManagementConfig(qualifier: String? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetRuntimeManagementConfigResponse {
        try await self.contract.functions.runtimeManagementConfig.getRuntimeManagementConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.GetRuntimeManagementConfigQuery(qualifier: qualifier)
        )
    }

    public func putRuntimeManagementConfig(
        _ query: AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfigQuery,
        _ request: AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfig
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PutRuntimeManagementConfigResponse {
        try await self.contract.functions.runtimeManagementConfig.putRuntimeManagementConfig(functionName: self.functionName, query, request)
    }
}
