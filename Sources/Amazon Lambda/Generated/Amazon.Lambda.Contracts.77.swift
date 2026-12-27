public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct DurableExecutionArn: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let durableExecutionArn: String
    }
}

extension Amazon.Lambda.Path {
    public func durableExecutionArn(_ durableExecutionArn: String) -> Amazon.Lambda.Path.DurableExecutionArn { .init(contract: contract, durableExecutionArn: durableExecutionArn) }
}

extension Amazon.Lambda.Path.DurableExecutionArn {
    public func checkpointDurableExecution(
        checkpointToken: String,
        updates: [Amazon.Lambda.OperationUpdate]? = nil,
        clientToken: String? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.CheckpointDurableExecutionResponse {
        try await self.contract.durableExecutions.checkpointDurableExecution(
            durableExecutionArn: self.durableExecutionArn,
            AmazonLambdaContracts.API.DurableExecutions.Request.CheckpointDurableExecution(checkpointToken: checkpointToken, updates: updates, clientToken: clientToken)
        )
    }

    public func getDurableExecution(includeExecutionData: Bool? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetDurableExecutionResponse {
        try await self.contract.durableExecutions.getDurableExecution(
            durableExecutionArn: self.durableExecutionArn,
            AmazonLambdaContracts.API.DurableExecutions.Request.GetDurableExecutionQuery(includeExecutionData: includeExecutionData)
        )
    }

    public func deleteDurableExecution() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.DeleteDurableExecutionResponse {
        try await self.contract.durableExecutions.deleteDurableExecution(durableExecutionArn: self.durableExecutionArn)
    }

    public func pauseDurableExecution(clientToken: String? = nil, reason: String? = nil, executionTimeoutPaused: Bool? = nil) async throws(Amazon.Lambda.Failure) {
        try await self.contract.durableExecutions.pauseDurableExecution(
            durableExecutionArn: self.durableExecutionArn,
            AmazonLambdaContracts.API.DurableExecutions.Request.PauseDurableExecution(clientToken: clientToken, reason: reason, executionTimeoutPaused: executionTimeoutPaused)
        )
    }

    public func resumeDurableExecution(clientToken: String? = nil, reason: String? = nil) async throws(Amazon.Lambda.Failure) {
        try await self.contract.durableExecutions.resumeDurableExecution(
            durableExecutionArn: self.durableExecutionArn,
            AmazonLambdaContracts.API.DurableExecutions.Request.ResumeDurableExecution(clientToken: clientToken, reason: reason)
        )
    }

    public func stopDurableExecution(
        errorMessage: String? = nil,
        errorType: String? = nil,
        errorData: String? = nil,
        stackTrace: [String]? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.StopDurableExecutionResponse {
        try await self.contract.durableExecutions.stopDurableExecution(
            durableExecutionArn: self.durableExecutionArn,
            AmazonLambdaContracts.API.DurableExecutions.Request.StopDurableExecution(errorMessage: errorMessage, errorType: errorType, errorData: errorData, stackTrace: stackTrace)
        )
    }
}
