public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct FunctionScalingConfig: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var functionScalingConfig: Amazon.Lambda.Path.Function.FunctionScalingConfig { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.FunctionScalingConfig {
    public func getFunctionScalingConfig(qualifier: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetFunctionScalingConfigResponse {
        try await self.contract.functions.functionScalingConfig.getFunctionScalingConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request.GetFunctionScalingConfigQuery(qualifier: qualifier)
        )
    }

    public func putFunctionScalingConfig(
        qualifier: String,
        functionScalingConfig: Amazon.Lambda.FunctionScalingConfig? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PutFunctionScalingConfigResponse {
        try await self.contract.functions.functionScalingConfig.putFunctionScalingConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request.PutFunctionScalingConfigQuery(qualifier: qualifier),
            AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request.PutFunctionScalingConfig(functionScalingConfig: functionScalingConfig)
        )
    }
}
