public import Amazon_Lambda_Types
public import Coder
public import IETF_RFC_3339

extension Amazon.Lambda.Path.Function {
    public struct DurableExecutions: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var durableExecutions: Amazon.Lambda.Path.Function.DurableExecutions { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.DurableExecutions {
    public func listDurableExecutionsByFunction(
        qualifier: String? = nil,
        durableExecutionName: String? = nil,
        statuses: [AmazonLambdaContracts.API.Functions.DurableExecutions.Request.ListDurableExecutionsByFunctionQuery.Statuses]? = nil,
        startedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        reverseOrder: Bool? = nil,
        marker: String? = nil,
        maxItems: Int32? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListDurableExecutionsByFunctionResponse {
        try await self.contract.functions.durableExecutions.listDurableExecutionsByFunction(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.DurableExecutions.Request.ListDurableExecutionsByFunctionQuery(
                qualifier: qualifier,
                durableExecutionName: durableExecutionName,
                statuses: statuses,
                startedAfter: startedAfter,
                startedBefore: startedBefore,
                reverseOrder: reverseOrder,
                marker: marker,
                maxItems: maxItems
            )
        )
    }
}
