import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScalingConfig: Hashable, Sendable, JSON.Coded {
        @Named("MaximumConcurrency")
        public var maximumConcurrency: Int32?

        public init(maximumConcurrency: Int32? = nil) {
            self.maximumConcurrency = maximumConcurrency
        }
    }
}
