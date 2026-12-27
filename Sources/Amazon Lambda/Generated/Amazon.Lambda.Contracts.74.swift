public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct Versions: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var versions: Amazon.Lambda.Path.Function.Versions { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.Versions {
    public func listVersionsByFunction(marker: String? = nil, maxItems: Int32? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListVersionsByFunctionResponse {
        try await self.contract.functions.versions.listVersionsByFunction(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Versions.Request.ListVersionsByFunctionQuery(marker: marker, maxItems: maxItems)
        )
    }

    public func publishVersion(
        codeSha256: String? = nil,
        description: String? = nil,
        revisionId: String? = nil,
        publishTo: String? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionConfiguration {
        try await self.contract.functions.versions.publishVersion(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Versions.Request.PublishVersion(codeSha256: codeSha256, description: description, revisionId: revisionId, publishTo: publishTo)
        )
    }
}
