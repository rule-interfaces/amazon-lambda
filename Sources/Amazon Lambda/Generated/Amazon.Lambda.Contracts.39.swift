public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct Layers: Sendable {
        package let contract: AmazonLambdaContracts.API
    }
}

extension Amazon.Lambda.Path {
    public var layers: Amazon.Lambda.Path.Layers { .init(contract: contract) }
}

extension Amazon.Lambda.Path.Layers {
    public func getLayerVersionByArn(arn: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetLayerVersionResponse {
        try await self.contract.layers.getLayerVersionByArn(AmazonLambdaContracts.API.Layers.Request.GetLayerVersionByArnQuery(arn: arn))
    }

    public func listLayers(
        compatibleArchitecture: AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.CompatibleArchitecture? = nil,
        compatibleRuntime: AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.CompatibleRuntime? = nil,
        marker: String? = nil,
        maxItems: Int32? = nil,
        states: [AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.States]? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListLayersResponse {
        try await self.contract.layers.listLayers(
            AmazonLambdaContracts.API.Layers.Request.ListLayersQuery(
                compatibleArchitecture: compatibleArchitecture,
                compatibleRuntime: compatibleRuntime,
                marker: marker,
                maxItems: maxItems,
                states: states
            )
        )
    }

    public func createLayer(layerName: String, description: String? = nil, tags: [String: String]? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.CreateLayerResponse {
        try await self.contract.layers.createLayer(AmazonLambdaContracts.API.Layers.Request.CreateLayer(layerName: layerName, description: description, tags: tags))
    }
}
