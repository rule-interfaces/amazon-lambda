public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.CapacityProvider {
    public struct FunctionVersions: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let capacityProviderName: String
    }
}

extension Amazon.Lambda.Path.CapacityProvider {
    public var functionVersions: Amazon.Lambda.Path.CapacityProvider.FunctionVersions { .init(contract: contract, capacityProviderName: capacityProviderName) }
}

extension Amazon.Lambda.Path.CapacityProvider.FunctionVersions {
    public func listFunctionVersionsByCapacityProvider(
        marker: String? = nil,
        maxItems: Int32? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListFunctionVersionsByCapacityProviderResponse {
        try await self.contract.capacityProviders.functionVersions.listFunctionVersionsByCapacityProvider(
            capacityProviderName: self.capacityProviderName,
            AmazonLambdaContracts.API.CapacityProviders.FunctionVersions.Request.ListFunctionVersionsByCapacityProviderQuery(marker: marker, maxItems: maxItems)
        )
    }
}
