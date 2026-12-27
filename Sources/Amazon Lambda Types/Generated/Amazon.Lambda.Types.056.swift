import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDurableExecutionsByFunctionResponse: Hashable, Sendable, JSON.Coded {
        @Named("DurableExecutions")
        public var durableExecutions: [Amazon.Lambda.Execution]?
        @Named("NextMarker")
        public var nextMarker: String?

        public init(durableExecutions: [Amazon.Lambda.Execution]? = nil, nextMarker: String? = nil) {
            self.durableExecutions = durableExecutions
            self.nextMarker = nextMarker
        }
    }
}
