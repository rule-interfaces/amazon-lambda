public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.DurableExecutionArn {
    public struct State: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let durableExecutionArn: String
    }
}

extension Amazon.Lambda.Path.DurableExecutionArn {
    public var state: Amazon.Lambda.Path.DurableExecutionArn.State { .init(contract: contract, durableExecutionArn: durableExecutionArn) }
}

extension Amazon.Lambda.Path.DurableExecutionArn.State {
    public func getDurableExecutionState(checkpointToken: String, marker: String? = nil, maxItems: Int32? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetDurableExecutionStateResponse {
        try await self.contract.durableExecutions.state.getDurableExecutionState(
            durableExecutionArn: self.durableExecutionArn,
            AmazonLambdaContracts.API.DurableExecutions.State.Request.GetDurableExecutionStateQuery(checkpointToken: checkpointToken, marker: marker, maxItems: maxItems)
        )
    }
}
