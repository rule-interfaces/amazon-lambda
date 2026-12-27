import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LayerVersionContentOutput: Hashable, Sendable, JSON.Coded {
        @Named("Location")
        public var location: String?
        @Named("CodeSha256")
        public var codeSha256: String?
        @Named("CodeSize")
        public var codeSize: Int64?
        @Named("SigningProfileVersionArn")
        public var signingProfileVersionArn: String?
        @Named("SigningJobArn")
        public var signingJobArn: String?
        @Named("ResolvedS3Object")
        public var resolvedS3Object: Amazon.Lambda.ResolvedS3Object?

        public init(
            location: String? = nil,
            codeSha256: String? = nil,
            codeSize: Int64? = nil,
            signingProfileVersionArn: String? = nil,
            signingJobArn: String? = nil,
            resolvedS3Object: Amazon.Lambda.ResolvedS3Object? = nil
        ) {
            self.location = location
            self.codeSha256 = codeSha256
            self.codeSize = codeSize
            self.signingProfileVersionArn = signingProfileVersionArn
            self.signingJobArn = signingJobArn
            self.resolvedS3Object = resolvedS3Object
        }
    }
}
