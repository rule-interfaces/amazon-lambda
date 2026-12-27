import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountUsage: Hashable, Sendable, JSON.Coded {
        @Named("TotalCodeSize")
        public var totalCodeSize: Int64?
        @Named("FunctionCount")
        public var functionCount: Int64?

        public init(totalCodeSize: Int64? = nil, functionCount: Int64? = nil) {
            self.totalCodeSize = totalCodeSize
            self.functionCount = functionCount
        }
    }
}
