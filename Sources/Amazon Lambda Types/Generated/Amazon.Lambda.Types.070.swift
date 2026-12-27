import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopDurableExecutionResponse: Hashable, Sendable, JSON.Coded {
        @Named("StopTimestamp")
        public var stopTimestamp: Double

        public init(stopTimestamp: Double) {
            self.stopTimestamp = stopTimestamp
        }
    }
}
