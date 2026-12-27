public import Amazon_Lambda_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension AmazonLambdaContracts.API.Functions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Code: Code.Interface, Sendable {
        public protocol Interface {
            func updateFunctionCode(
                functionName: String,
                _ request: AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionConfiguration
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Code: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.Code.UpdateFunctionCode: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2015-03-31/functions"
        \.functionName
        "code"
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Code {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.Code.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFunctionCode: Hashable, Sendable, JSON.Coded {
        @Named("ZipFile")
        public var zipFile: IETF.RFC.`4648`.Base64.Bytes?
        @Named("S3Bucket")
        public var s3Bucket: String?
        @Named("S3Key")
        public var s3Key: String?
        @Named("S3ObjectVersion")
        public var s3ObjectVersion: String?
        @Named("S3ObjectStorageMode")
        public var s3ObjectStorageMode: AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode.S3ObjectStorageMode?
        @Named("ImageUri")
        public var imageUri: String?
        @Named("Architectures")
        public var architectures: [AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode.Architectures]?
        @Named("Publish")
        public var publish: Bool?
        @Named("PublishTo")
        public var publishTo: String?
        @Named("DryRun")
        public var dryRun: Bool?
        @Named("RevisionId")
        public var revisionId: String?
        @Named("SourceKMSKeyArn")
        public var sourceKmsKeyArn: String?

        public init(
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
        ) {
            self.zipFile = zipFile
            self.s3Bucket = s3Bucket
            self.s3Key = s3Key
            self.s3ObjectVersion = s3ObjectVersion
            self.s3ObjectStorageMode = s3ObjectStorageMode
            self.imageUri = imageUri
            self.architectures = architectures
            self.publish = publish
            self.publishTo = publishTo
            self.dryRun = dryRun
            self.revisionId = revisionId
            self.sourceKmsKeyArn = sourceKmsKeyArn
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode.S3ObjectStorageMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COPY": .copy
            case "REFERENCE": .reference
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .copy: "COPY"
        case .reference: "REFERENCE"
        case .other(let value): value
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode.Architectures {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "x86_64": .x8664
            case "arm64": .arm64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .x8664: "x86_64"
        case .arm64: "arm64"
        case .other(let value): value
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode {
    public enum S3ObjectStorageMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case copy
        case reference
        case other(String)
    }
}

extension AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode {
    public enum Architectures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case x8664
        case arm64
        case other(String)
    }
}

extension AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "zipFile": zipFile.map { _ in "hidden" } as Any,
                "s3Bucket": s3Bucket as Any,
                "s3Key": s3Key as Any,
                "s3ObjectVersion": s3ObjectVersion as Any,
                "s3ObjectStorageMode": s3ObjectStorageMode as Any,
                "imageUri": imageUri as Any,
                "architectures": architectures as Any,
                "publish": publish as Any,
                "publishTo": publishTo as Any,
                "dryRun": dryRun as Any,
                "revisionId": revisionId as Any,
                "sourceKmsKeyArn": sourceKmsKeyArn as Any,
            ],
            displayStyle: .struct
        )
    }
}
