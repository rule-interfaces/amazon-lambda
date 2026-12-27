import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFunctionEventInvokeConfigsResponse: Hashable, Sendable, JSON.Coded {
        @Named("FunctionEventInvokeConfigs")
        public var functionEventInvokeConfigs: [Amazon.Lambda.FunctionEventInvokeConfig]?
        @Named("NextMarker")
        public var nextMarker: String?

        public init(functionEventInvokeConfigs: [Amazon.Lambda.FunctionEventInvokeConfig]? = nil, nextMarker: String? = nil) {
            self.functionEventInvokeConfigs = functionEventInvokeConfigs
            self.nextMarker = nextMarker
        }
    }
}
