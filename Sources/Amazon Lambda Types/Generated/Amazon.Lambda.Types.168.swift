import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChainedInvokeSucceededDetails: Hashable, Sendable, JSON.Coded {
        @Named("Result")
        public var result: Amazon.Lambda.EventResult

        public init(result: Amazon.Lambda.EventResult) {
            self.result = result
        }
    }
}
