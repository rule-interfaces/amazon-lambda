public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct Layer: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let layerName: String
    }
}

extension Amazon.Lambda.Path {
    public func layer(_ layerName: String) -> Amazon.Lambda.Path.Layer { .init(contract: contract, layerName: layerName) }
}

extension Amazon.Lambda.Path.Layer {
    public func getLayer() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetLayerResponse { try await self.contract.layers.getLayer(layerName: self.layerName) }

    public func updateLayer(description: String? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.UpdateLayerResponse {
        try await self.contract.layers.updateLayer(layerName: self.layerName, AmazonLambdaContracts.API.Layers.Request.UpdateLayer(description: description))
    }

    public func deleteLayer() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.DeleteLayerResponse { try await self.contract.layers.deleteLayer(layerName: self.layerName) }
}
