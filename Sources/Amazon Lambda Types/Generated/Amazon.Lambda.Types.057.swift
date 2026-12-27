import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFunctionUrlConfigsResponse: Hashable, Sendable, JSON.Coded {
        @Named("FunctionUrlConfigs")
        public var functionUrlConfigs: [Amazon.Lambda.FunctionUrlConfig]
        @Named("NextMarker")
        public var nextMarker: String?

        public init(functionUrlConfigs: [Amazon.Lambda.FunctionUrlConfig], nextMarker: String? = nil) {
            self.functionUrlConfigs = functionUrlConfigs
            self.nextMarker = nextMarker
        }
    }
}
