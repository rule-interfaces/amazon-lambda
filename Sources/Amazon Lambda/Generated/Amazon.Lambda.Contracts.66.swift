public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function.EventInvokeConfig {
    public struct List: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function.EventInvokeConfig {
    public var list: Amazon.Lambda.Path.Function.EventInvokeConfig.List { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.EventInvokeConfig.List {
    public func listFunctionEventInvokeConfigs(marker: String? = nil, maxItems: Int32? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListFunctionEventInvokeConfigsResponse {
        try await self.contract.functions.eventInvokeConfig.list.listFunctionEventInvokeConfigs(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.EventInvokeConfig.List.Request.ListFunctionEventInvokeConfigsQuery(marker: marker, maxItems: maxItems)
        )
    }
}
