import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TraceHeader: Hashable, Sendable, JSON.Coded {
        @Named("XAmznTraceId")
        public var xAmznTraceId: String?

        public init(xAmznTraceId: String? = nil) {
            self.xAmznTraceId = xAmznTraceId
        }
    }
}
