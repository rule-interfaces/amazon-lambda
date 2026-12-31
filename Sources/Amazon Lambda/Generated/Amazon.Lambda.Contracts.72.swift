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
        executionStatuses: [AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunction.ExecutionStatuses],
        qualifier: String? = nil,
        startedBefore: Double? = nil,
        stopReason: String? = nil,
        dryRun: Bool? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.StopDurableExecutionsByFunctionResponse {
        try await self.contract.functions.durableExecutions.stop.stopDurableExecutionsByFunction(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunctionQuery(qualifier: qualifier),
            AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunction(
                executionStatuses: executionStatuses,
                startedBefore: startedBefore,
                stopReason: stopReason,
                dryRun: dryRun
            )
        )
    }
}
