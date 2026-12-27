import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowedPublishers: Hashable, Sendable, JSON.Coded {
        @Named("SigningProfileVersionArns")
        public var signingProfileVersionArns: [String]

        public init(signingProfileVersionArns: [String]) {
            self.signingProfileVersionArns = signingProfileVersionArns
        }
    }
}
