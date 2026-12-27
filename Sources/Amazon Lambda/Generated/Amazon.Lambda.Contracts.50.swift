public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Layer {
    public struct Versions: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let layerName: String
    }
}

extension Amazon.Lambda.Path.Layer {
    public var versions: Amazon.Lambda.Path.Layer.Versions { .init(contract: contract, layerName: layerName) }
}

extension Amazon.Lambda.Path.Layer.Versions {
    public func listLayerVersions(
        compatibleArchitecture: AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery.CompatibleArchitecture? = nil,
        compatibleRuntime: AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery.CompatibleRuntime? = nil,
        marker: String? = nil,
        maxItems: Int32? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListLayerVersionsResponse {
        try await self.contract.layers.versions.listLayerVersions(
            layerName: self.layerName,
            AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery(
                compatibleArchitecture: compatibleArchitecture,
                compatibleRuntime: compatibleRuntime,
                marker: marker,
                maxItems: maxItems
            )
        )
    }

    public func publishLayerVersion(
        content: Amazon.Lambda.LayerVersionContentInput,
        description: String? = nil,
        compatibleArchitectures: [AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion.CompatibleArchitectures]? = nil,
        compatibleRuntimes: [AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion.CompatibleRuntimes]? = nil,
        licenseInfo: String? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PublishLayerVersionResponse {
        try await self.contract.layers.versions.publishLayerVersion(
            layerName: self.layerName,
            AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion(
                content: content,
                description: description,
                compatibleArchitectures: compatibleArchitectures,
                compatibleRuntimes: compatibleRuntimes,
                licenseInfo: licenseInfo
            )
        )
    }
}
