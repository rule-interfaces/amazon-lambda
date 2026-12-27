import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Concurrency: Hashable, Sendable, JSON.Coded {
        @Named("ReservedConcurrentExecutions")
        public var reservedConcurrentExecutions: Int32?

        public init(reservedConcurrentExecutions: Int32? = nil) {
            self.reservedConcurrentExecutions = reservedConcurrentExecutions
        }
    }
}
