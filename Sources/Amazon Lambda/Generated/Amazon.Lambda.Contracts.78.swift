public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.DurableExecutionArn {
    public struct History: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let durableExecutionArn: String
    }
}

extension Amazon.Lambda.Path.DurableExecutionArn {
    public var history: Amazon.Lambda.Path.DurableExecutionArn.History { .init(contract: contract, durableExecutionArn: durableExecutionArn) }
}

extension Amazon.Lambda.Path.DurableExecutionArn.History {
    public func getDurableExecutionHistory(
        includeExecutionData: Bool? = nil,
        maxItems: Int32? = nil,
        marker: String? = nil,
        reverseOrder: Bool? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetDurableExecutionHistoryResponse {
        try await self.contract.durableExecutions.history.getDurableExecutionHistory(
            durableExecutionArn: self.durableExecutionArn,
            AmazonLambdaContracts.API.DurableExecutions.History.Request.GetDurableExecutionHistoryQuery(
                includeExecutionData: includeExecutionData,
                maxItems: maxItems,
                marker: marker,
                reverseOrder: reverseOrder
            )
        )
    }
}
