import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutFunctionCodeSigningConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("CodeSigningConfigArn")
        public var codeSigningConfigArn: String
        @Named("FunctionName")
        public var functionName: String

        public init(codeSigningConfigArn: String, functionName: String) {
            self.codeSigningConfigArn = codeSigningConfigArn
            self.functionName = functionName
        }
    }
}
