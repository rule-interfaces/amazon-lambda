public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct CapacityProviders: Sendable {
        package let contract: AmazonLambdaContracts.API
    }
}

extension Amazon.Lambda.Path {
    public var capacityProviders: Amazon.Lambda.Path.CapacityProviders { .init(contract: contract) }
}

extension Amazon.Lambda.Path.CapacityProviders {
    public func listCapacityProviders(
        state: AmazonLambdaContracts.API.CapacityProviders.Request.ListCapacityProvidersQuery.State? = nil,
        marker: String? = nil,
        maxItems: Int32? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListCapacityProvidersResponse {
        try await self.contract.capacityProviders.listCapacityProviders(
            AmazonLambdaContracts.API.CapacityProviders.Request.ListCapacityProvidersQuery(state: state, marker: marker, maxItems: maxItems)
        )
    }

    public func createCapacityProvider(
        capacityProviderName: String,
        vpcConfig: Amazon.Lambda.CapacityProviderVpcConfig,
        permissionsConfig: Amazon.Lambda.CapacityProviderPermissionsConfig,
        instanceRequirements: Amazon.Lambda.InstanceRequirements? = nil,
        capacityProviderScalingConfig: Amazon.Lambda.CapacityProviderScalingConfig? = nil,
        kmsKeyArn: String? = nil,
        tags: [String: String]? = nil,
        propagateTags: Amazon.Lambda.PropagateTags? = nil,
        telemetryConfig: Amazon.Lambda.CapacityProviderTelemetryConfig? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.CreateCapacityProviderResponse {
        try await self.contract.capacityProviders.createCapacityProvider(
            AmazonLambdaContracts.API.CapacityProviders.Request.CreateCapacityProvider(
                capacityProviderName: capacityProviderName,
                vpcConfig: vpcConfig,
                permissionsConfig: permissionsConfig,
                instanceRequirements: instanceRequirements,
                capacityProviderScalingConfig: capacityProviderScalingConfig,
                kmsKeyArn: kmsKeyArn,
                tags: tags,
                propagateTags: propagateTags,
                telemetryConfig: telemetryConfig
            )
        )
    }
}
