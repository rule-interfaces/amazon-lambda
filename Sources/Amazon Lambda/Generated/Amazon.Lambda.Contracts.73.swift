public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct Urls: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var urls: Amazon.Lambda.Path.Function.Urls { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.Urls {
    public func listFunctionUrlConfigs(marker: String? = nil, maxItems: Int32? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListFunctionUrlConfigsResponse {
        try await self.contract.functions.urls.listFunctionUrlConfigs(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Urls.Request.ListFunctionUrlConfigsQuery(marker: marker, maxItems: maxItems)
        )
    }
}
