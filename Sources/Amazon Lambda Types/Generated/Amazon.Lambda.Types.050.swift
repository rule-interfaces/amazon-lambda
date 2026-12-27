import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFunctionScalingConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("FunctionArn")
        public var functionArn: String?
        @Named("AppliedFunctionScalingConfig")
        public var appliedFunctionScalingConfig: Amazon.Lambda.FunctionScalingConfig?
        @Named("RequestedFunctionScalingConfig")
        public var requestedFunctionScalingConfig: Amazon.Lambda.FunctionScalingConfig?

        public init(functionArn: String? = nil, appliedFunctionScalingConfig: Amazon.Lambda.FunctionScalingConfig? = nil, requestedFunctionScalingConfig: Amazon.Lambda.FunctionScalingConfig? = nil) {
            self.functionArn = functionArn
            self.appliedFunctionScalingConfig = appliedFunctionScalingConfig
            self.requestedFunctionScalingConfig = requestedFunctionScalingConfig
        }
    }
}
