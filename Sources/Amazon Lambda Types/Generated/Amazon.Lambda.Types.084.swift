import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCodeSigningConfigsResponse: Hashable, Sendable, JSON.Coded {
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("CodeSigningConfigs")
        public var codeSigningConfigs: [Amazon.Lambda.CodeSigningConfig]?

        public init(nextMarker: String? = nil, codeSigningConfigs: [Amazon.Lambda.CodeSigningConfig]? = nil) {
            self.nextMarker = nextMarker
            self.codeSigningConfigs = codeSigningConfigs
        }
    }
}
