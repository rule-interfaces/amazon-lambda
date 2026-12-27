import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionCodeLocation: Hashable, Sendable, JSON.Coded {
        @Named("RepositoryType")
        public var repositoryType: String?
        @Named("Location")
        public var location: String?
        @Named("ImageUri")
        public var imageUri: String?
        @Named("ResolvedImageUri")
        public var resolvedImageUri: String?
        @Named("ResolvedS3Object")
        public var resolvedS3Object: Amazon.Lambda.ResolvedS3Object?
        @Named("SourceKMSKeyArn")
        public var sourceKmsKeyArn: String?
        @Named("Error")
        public var error: Amazon.Lambda.FunctionCodeLocationError?

        public init(
            repositoryType: String? = nil,
            location: String? = nil,
            imageUri: String? = nil,
            resolvedImageUri: String? = nil,
            resolvedS3Object: Amazon.Lambda.ResolvedS3Object? = nil,
            sourceKmsKeyArn: String? = nil,
            error: Amazon.Lambda.FunctionCodeLocationError? = nil
        ) {
            self.repositoryType = repositoryType
            self.location = location
            self.imageUri = imageUri
            self.resolvedImageUri = resolvedImageUri
            self.resolvedS3Object = resolvedS3Object
            self.sourceKmsKeyArn = sourceKmsKeyArn
            self.error = error
        }
    }
}
