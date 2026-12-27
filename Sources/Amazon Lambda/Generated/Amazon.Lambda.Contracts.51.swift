public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Layer {
    public struct Version: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let layerName: String
        package let versionNumber: Int64
    }
}

extension Amazon.Lambda.Path.Layer {
    public func version(_ versionNumber: Int64) -> Amazon.Lambda.Path.Layer.Version { .init(contract: contract, layerName: layerName, versionNumber: versionNumber) }
}

extension Amazon.Lambda.Path.Layer.Version {
    public func getLayerVersion() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetLayerVersionResponse {
        try await self.contract.layers.versions.getLayerVersion(layerName: self.layerName, versionNumber: self.versionNumber)
    }

    public func deleteLayerVersion() async throws(Amazon.Lambda.Failure) { try await self.contract.layers.versions.deleteLayerVersion(layerName: self.layerName, versionNumber: self.versionNumber) }
}
