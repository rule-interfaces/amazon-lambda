public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct Url: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var url: Amazon.Lambda.Path.Function.Url { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.Url {
    public func getFunctionUrlConfig(qualifier: String? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetFunctionUrlConfigResponse {
        try await self.contract.functions.url.getFunctionUrlConfig(functionName: self.functionName, AmazonLambdaContracts.API.Functions.Url.Request.GetFunctionUrlConfigQuery(qualifier: qualifier))
    }

    public func createFunctionUrlConfig(
        authType: AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig.AuthType,
        qualifier: String? = nil,
        cors: Amazon.Lambda.Cors? = nil,
        invokeMode: AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig.InvokeMode? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.CreateFunctionUrlConfigResponse {
        try await self.contract.functions.url.createFunctionUrlConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfigQuery(qualifier: qualifier),
            AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig(authType: authType, cors: cors, invokeMode: invokeMode)
        )
    }

    public func updateFunctionUrlConfig(
        qualifier: String? = nil,
        authType: AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig.AuthType? = nil,
        cors: Amazon.Lambda.Cors? = nil,
        invokeMode: AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig.InvokeMode? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.UpdateFunctionUrlConfigResponse {
        try await self.contract.functions.url.updateFunctionUrlConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfigQuery(qualifier: qualifier),
            AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig(authType: authType, cors: cors, invokeMode: invokeMode)
        )
    }

    public func deleteFunctionUrlConfig(qualifier: String? = nil) async throws(Amazon.Lambda.Failure) {
        try await self.contract.functions.url.deleteFunctionUrlConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Url.Request.DeleteFunctionUrlConfigQuery(qualifier: qualifier)
        )
    }
}
