public import Amazon_Lambda_Types
public import IETF_RFC_4648

extension Amazon.Lambda.Path.Function {
    public struct Code: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var code: Amazon.Lambda.Path.Function.Code { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.Code {
    public func updateFunctionCode(
        zipFile: IETF.RFC.`4648`.Base64.Bytes? = nil,
        s3Bucket: String? = nil,
        s3Key: String? = nil,
        s3ObjectVersion: String? = nil,
        s3ObjectStorageMode: AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode.S3ObjectStorageMode? = nil,
        imageUri: String? = nil,
        architectures: [AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode.Architectures]? = nil,
        publish: Bool? = nil,
        publishTo: String? = nil,
        dryRun: Bool? = nil,
        revisionId: String? = nil,
        sourceKmsKeyArn: String? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionConfiguration {
        try await self.contract.functions.code.updateFunctionCode(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode(
                zipFile: zipFile,
                s3Bucket: s3Bucket,
                s3Key: s3Key,
                s3ObjectVersion: s3ObjectVersion,
                s3ObjectStorageMode: s3ObjectStorageMode,
                imageUri: imageUri,
                architectures: architectures,
                publish: publish,
                publishTo: publishTo,
                dryRun: dryRun,
                revisionId: revisionId,
                sourceKmsKeyArn: sourceKmsKeyArn
            )
        )
    }
}
