public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Layer.Version {
    public struct Statement: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let layerName: String
        package let versionNumber: Int64
        package let statementId: String
    }
}

extension Amazon.Lambda.Path.Layer.Version {
    public func statement(_ statementId: String) -> Amazon.Lambda.Path.Layer.Version.Statement {
        .init(contract: contract, layerName: layerName, versionNumber: versionNumber, statementId: statementId)
    }
}

extension Amazon.Lambda.Path.Layer.Version.Statement {
    public func removeLayerVersionPermission(revisionId: String? = nil) async throws(Amazon.Lambda.Failure) {
        try await self.contract.layers.versions.policy.removeLayerVersionPermission(
            layerName: self.layerName,
            versionNumber: self.versionNumber,
            statementId: self.statementId,
            AmazonLambdaContracts.API.Layers.Versions.Policy.Request.RemoveLayerVersionPermissionQuery(revisionId: revisionId)
        )
    }
}
