import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LayerVersionContentInput: Hashable, Sendable, JSON.Coded {
        @Named("S3Bucket")
        public var s3Bucket: String?
        @Named("S3Key")
        public var s3Key: String?
        @Named("S3ObjectVersion")
        public var s3ObjectVersion: String?
        @Named("S3ObjectStorageMode")
        public var s3ObjectStorageMode: Amazon.Lambda.LayerVersionContentInput.S3ObjectStorageMode?
        @Named("ZipFile")
        public var zipFile: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            s3Bucket: String? = nil,
            s3Key: String? = nil,
            s3ObjectVersion: String? = nil,
            s3ObjectStorageMode: Amazon.Lambda.LayerVersionContentInput.S3ObjectStorageMode? = nil,
            zipFile: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.s3Bucket = s3Bucket
            self.s3Key = s3Key
            self.s3ObjectVersion = s3ObjectVersion
            self.s3ObjectStorageMode = s3ObjectStorageMode
            self.zipFile = zipFile
        }
    }
}

extension Amazon.Lambda.LayerVersionContentInput.S3ObjectStorageMode {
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

extension Amazon.Lambda.LayerVersionContentInput {
    public enum S3ObjectStorageMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case copy
        case reference
        case other(String)
    }
}

extension Amazon.Lambda.LayerVersionContentInput: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "s3Bucket": s3Bucket as Any,
                "s3Key": s3Key as Any,
                "s3ObjectVersion": s3ObjectVersion as Any,
                "s3ObjectStorageMode": s3ObjectStorageMode as Any,
                "zipFile": zipFile.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
