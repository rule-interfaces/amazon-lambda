public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function.Aliases {
    public struct Item: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
        package let name: String
    }
}

extension Amazon.Lambda.Path.Function.Aliases {
    public func callAsFunction(_ name: String) -> Amazon.Lambda.Path.Function.Aliases.Item { .init(contract: contract, functionName: functionName, name: name) }
}

extension Amazon.Lambda.Path.Function.Aliases.Item {
    public func getAlias() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.AliasConfiguration {
        try await self.contract.functions.aliases.getAlias(functionName: self.functionName, name: self.name)
    }

    public func updateAlias(
        functionVersion: String? = nil,
        description: String? = nil,
        routingConfig: Amazon.Lambda.AliasRoutingConfiguration? = nil,
        revisionId: String? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.AliasConfiguration {
        try await self.contract.functions.aliases.updateAlias(
            functionName: self.functionName,
            name: self.name,
            AmazonLambdaContracts.API.Functions.Aliases.Request.UpdateAlias(functionVersion: functionVersion, description: description, routingConfig: routingConfig, revisionId: revisionId)
        )
    }

    public func deleteAlias() async throws(Amazon.Lambda.Failure) { try await self.contract.functions.aliases.deleteAlias(functionName: self.functionName, name: self.name) }
}
