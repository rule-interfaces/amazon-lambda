public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct RecursionConfig: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var recursionConfig: Amazon.Lambda.Path.Function.RecursionConfig { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.RecursionConfig {
    public func getFunctionRecursionConfig() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetFunctionRecursionConfigResponse {
        try await self.contract.functions.recursionConfig.getFunctionRecursionConfig(functionName: self.functionName)
    }

    public func putFunctionRecursionConfig(
        recursiveLoop: AmazonLambdaContracts.API.Functions.RecursionConfig.Request.PutFunctionRecursionConfig.RecursiveLoop
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PutFunctionRecursionConfigResponse {
        try await self.contract.functions.recursionConfig.putFunctionRecursionConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.RecursionConfig.Request.PutFunctionRecursionConfig(recursiveLoop: recursiveLoop)
        )
    }
}
