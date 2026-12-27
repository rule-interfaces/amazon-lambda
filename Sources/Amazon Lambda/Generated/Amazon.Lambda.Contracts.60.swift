public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct Aliases: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var aliases: Amazon.Lambda.Path.Function.Aliases { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.Aliases {
    public func listAliases(functionVersion: String? = nil, marker: String? = nil, maxItems: Int32? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListAliasesResponse {
        try await self.contract.functions.aliases.listAliases(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Aliases.Request.ListAliasesQuery(functionVersion: functionVersion, marker: marker, maxItems: maxItems)
        )
    }

    public func createAlias(
        name: String,
        functionVersion: String,
        description: String? = nil,
        routingConfig: Amazon.Lambda.AliasRoutingConfiguration? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.AliasConfiguration {
        try await self.contract.functions.aliases.createAlias(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Aliases.Request.CreateAlias(name: name, functionVersion: functionVersion, description: description, routingConfig: routingConfig)
        )
    }
}
