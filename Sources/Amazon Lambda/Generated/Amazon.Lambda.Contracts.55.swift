public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct ProvisionedConcurrency: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var provisionedConcurrency: Amazon.Lambda.Path.Function.ProvisionedConcurrency { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.ProvisionedConcurrency {
    public func listProvisionedConcurrencyConfigs(marker: String? = nil, maxItems: Int32? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListProvisionedConcurrencyConfigsResponse {
        try await self.contract.functions.provisionedConcurrency.listProvisionedConcurrencyConfigs(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.ListProvisionedConcurrencyConfigsQuery(marker: marker, maxItems: maxItems)
        )
    }

    public func getProvisionedConcurrencyConfig(qualifier: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetProvisionedConcurrencyConfigResponse {
        try await self.contract.functions.provisionedConcurrency.getProvisionedConcurrencyConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.GetProvisionedConcurrencyConfigQuery(qualifier: qualifier)
        )
    }

    public func putProvisionedConcurrencyConfig(
        qualifier: String,
        provisionedConcurrentExecutions: Int32
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PutProvisionedConcurrencyConfigResponse {
        try await self.contract.functions.provisionedConcurrency.putProvisionedConcurrencyConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.PutProvisionedConcurrencyConfigQuery(qualifier: qualifier),
            AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.PutProvisionedConcurrencyConfig(provisionedConcurrentExecutions: provisionedConcurrentExecutions)
        )
    }

    public func deleteProvisionedConcurrencyConfig(qualifier: String) async throws(Amazon.Lambda.Failure) {
        try await self.contract.functions.provisionedConcurrency.deleteProvisionedConcurrencyConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.DeleteProvisionedConcurrencyConfigQuery(qualifier: qualifier)
        )
    }
}
