import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionScalingConfig: Hashable, Sendable, JSON.Coded {
        @Named("MinExecutionEnvironments")
        public var minExecutionEnvironments: Int32?
        @Named("MaxExecutionEnvironments")
        public var maxExecutionEnvironments: Int32?

        public init(minExecutionEnvironments: Int32? = nil, maxExecutionEnvironments: Int32? = nil) {
            self.minExecutionEnvironments = minExecutionEnvironments
            self.maxExecutionEnvironments = maxExecutionEnvironments
        }
    }
}
