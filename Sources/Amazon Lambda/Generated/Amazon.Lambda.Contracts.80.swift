public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct CapacityProvider: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let capacityProviderName: String
    }
}

extension Amazon.Lambda.Path {
    public func capacityProvider(_ capacityProviderName: String) -> Amazon.Lambda.Path.CapacityProvider { .init(contract: contract, capacityProviderName: capacityProviderName) }
}

extension Amazon.Lambda.Path.CapacityProvider {
    public func getCapacityProvider() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetCapacityProviderResponse {
        try await self.contract.capacityProviders.getCapacityProvider(capacityProviderName: self.capacityProviderName)
    }

    public func updateCapacityProvider(
        capacityProviderScalingConfig: Amazon.Lambda.CapacityProviderScalingConfig? = nil,
        propagateTags: Amazon.Lambda.PropagateTags? = nil,
        telemetryConfig: Amazon.Lambda.CapacityProviderTelemetryConfig? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.UpdateCapacityProviderResponse {
        try await self.contract.capacityProviders.updateCapacityProvider(
            capacityProviderName: self.capacityProviderName,
            AmazonLambdaContracts.API.CapacityProviders.Request.UpdateCapacityProvider(
                capacityProviderScalingConfig: capacityProviderScalingConfig,
                propagateTags: propagateTags,
                telemetryConfig: telemetryConfig
            )
        )
    }

    public func deleteCapacityProvider() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.DeleteCapacityProviderResponse {
        try await self.contract.capacityProviders.deleteCapacityProvider(capacityProviderName: self.capacityProviderName)
    }
}
