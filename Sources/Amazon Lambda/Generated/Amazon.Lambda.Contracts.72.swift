public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function.DurableExecutions {
    public struct Stop: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function.DurableExecutions {
    public var stop: Amazon.Lambda.Path.Function.DurableExecutions.Stop { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.DurableExecutions.Stop {
    public func stopDurableExecutionsByFunction(
        _ query: AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunctionQuery,
        _ request: AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunction
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.StopDurableExecutionsByFunctionResponse {
        try await self.contract.functions.durableExecutions.stop.stopDurableExecutionsByFunction(functionName: self.functionName, query, request)
    }
}
