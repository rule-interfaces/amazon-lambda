import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSystemConfig: Hashable, Sendable, JSON.Coded {
        @Named("Arn")
        public var arn: String
        @Named("LocalMountPath")
        public var localMountPath: String
        @Named("S3FilesConfig")
        public var s3FilesConfig: Amazon.Lambda.S3FilesConfig?

        public init(arn: String, localMountPath: String, s3FilesConfig: Amazon.Lambda.S3FilesConfig? = nil) {
            self.arn = arn
            self.localMountPath = localMountPath
            self.s3FilesConfig = s3FilesConfig
        }
    }
}
