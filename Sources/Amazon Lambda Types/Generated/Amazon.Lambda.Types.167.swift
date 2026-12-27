import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChainedInvokeStartedDetails: Hashable, Sendable, JSON.Coded {
        @Named("FunctionName")
        public var functionName: String
        @Named("TenantId")
        public var tenantId: String?
        @Named("Input")
        public var input: Amazon.Lambda.EventInput?
        @Named("ExecutedVersion")
        public var executedVersion: String?
        @Named("DurableExecutionArn")
        public var durableExecutionArn: String?

        public init(functionName: String, tenantId: String? = nil, input: Amazon.Lambda.EventInput? = nil, executedVersion: String? = nil, durableExecutionArn: String? = nil) {
            self.functionName = functionName
            self.tenantId = tenantId
            self.input = input
            self.executedVersion = executedVersion
            self.durableExecutionArn = durableExecutionArn
        }
    }
}
