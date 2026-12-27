import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolvedS3Object: Hashable, Sendable, JSON.Coded {
        @Named("S3Bucket")
        public var s3Bucket: String?
        @Named("S3Key")
        public var s3Key: String?
        @Named("S3ObjectVersion")
        public var s3ObjectVersion: String?

        public init(s3Bucket: String? = nil, s3Key: String? = nil, s3ObjectVersion: String? = nil) {
            self.s3Bucket = s3Bucket
            self.s3Key = s3Key
            self.s3ObjectVersion = s3ObjectVersion
        }
    }
}
