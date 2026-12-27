import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Layer: Hashable, Sendable, JSON.Coded {
        @Named("Arn")
        public var arn: String?
        @Named("CodeSize")
        public var codeSize: Int64?
        @Named("SigningProfileVersionArn")
        public var signingProfileVersionArn: String?
        @Named("SigningJobArn")
        public var signingJobArn: String?

        public init(arn: String? = nil, codeSize: Int64? = nil, signingProfileVersionArn: String? = nil, signingJobArn: String? = nil) {
            self.arn = arn
            self.codeSize = codeSize
            self.signingProfileVersionArn = signingProfileVersionArn
            self.signingJobArn = signingJobArn
        }
    }
}
