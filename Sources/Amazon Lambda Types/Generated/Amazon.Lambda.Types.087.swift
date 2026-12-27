import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCodeSigningConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("CodeSigningConfig")
        public var codeSigningConfig: Amazon.Lambda.CodeSigningConfig

        public init(codeSigningConfig: Amazon.Lambda.CodeSigningConfig) {
            self.codeSigningConfig = codeSigningConfig
        }
    }
}
