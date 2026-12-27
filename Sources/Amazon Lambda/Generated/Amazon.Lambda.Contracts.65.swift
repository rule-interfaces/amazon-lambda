public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct EventInvokeConfig: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var eventInvokeConfig: Amazon.Lambda.Path.Function.EventInvokeConfig { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.EventInvokeConfig {
    public func getFunctionEventInvokeConfig(qualifier: String? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionEventInvokeConfig {
        try await self.contract.functions.eventInvokeConfig.getFunctionEventInvokeConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.GetFunctionEventInvokeConfigQuery(qualifier: qualifier)
        )
    }

    public func updateFunctionEventInvokeConfig(
        _ query: AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.UpdateFunctionEventInvokeConfigQuery,
        _ request: AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.UpdateFunctionEventInvokeConfig
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionEventInvokeConfig {
        try await self.contract.functions.eventInvokeConfig.updateFunctionEventInvokeConfig(functionName: self.functionName, query, request)
    }

    public func putFunctionEventInvokeConfig(
        _ query: AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.PutFunctionEventInvokeConfigQuery,
        _ request: AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.PutFunctionEventInvokeConfig
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionEventInvokeConfig {
        try await self.contract.functions.eventInvokeConfig.putFunctionEventInvokeConfig(functionName: self.functionName, query, request)
    }

    public func deleteFunctionEventInvokeConfig(qualifier: String? = nil) async throws(Amazon.Lambda.Failure) {
        try await self.contract.functions.eventInvokeConfig.deleteFunctionEventInvokeConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.DeleteFunctionEventInvokeConfigQuery(qualifier: qualifier)
        )
    }
}
