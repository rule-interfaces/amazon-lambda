public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Layer.Version {
    public struct Policy: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let layerName: String
        package let versionNumber: Int64
    }
}

extension Amazon.Lambda.Path.Layer.Version {
    public var policy: Amazon.Lambda.Path.Layer.Version.Policy { .init(contract: contract, layerName: layerName, versionNumber: versionNumber) }
}

extension Amazon.Lambda.Path.Layer.Version.Policy {
    public func getLayerVersionPolicy() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetLayerVersionPolicyResponse {
        try await self.contract.layers.versions.policy.getLayerVersionPolicy(layerName: self.layerName, versionNumber: self.versionNumber)
    }

    public func addLayerVersionPermission(
        _ query: AmazonLambdaContracts.API.Layers.Versions.Policy.Request.AddLayerVersionPermissionQuery,
        _ request: AmazonLambdaContracts.API.Layers.Versions.Policy.Request.AddLayerVersionPermission
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.AddLayerVersionPermissionResponse {
        try await self.contract.layers.versions.policy.addLayerVersionPermission(layerName: self.layerName, versionNumber: self.versionNumber, query, request)
    }
}
