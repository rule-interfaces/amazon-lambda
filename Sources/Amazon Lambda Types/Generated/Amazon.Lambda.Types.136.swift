import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChainedInvokeOptions: Hashable, Sendable, JSON.Coded {
        @Named("FunctionName")
        public var functionName: String
        @Named("TenantId")
        public var tenantId: String?
        @Named("ClientContext")
        public var clientContext: String?
        @Named("XAmznTraceId")
        public var xAmznTraceId: String?

        public init(functionName: String, tenantId: String? = nil, clientContext: String? = nil, xAmznTraceId: String? = nil) {
            self.functionName = functionName
            self.tenantId = tenantId
            self.clientContext = clientContext
            self.xAmznTraceId = xAmznTraceId
        }
    }
}
