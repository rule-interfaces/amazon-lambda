import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckpointDurableExecutionResponse: Hashable, Sendable, JSON.Coded {
        @Named("NewExecutionState")
        public var newExecutionState: Amazon.Lambda.CheckpointUpdatedExecutionState
        @Named("CheckpointToken")
        public var checkpointToken: String?

        public init(newExecutionState: Amazon.Lambda.CheckpointUpdatedExecutionState, checkpointToken: String? = nil) {
            self.newExecutionState = newExecutionState
            self.checkpointToken = checkpointToken
        }
    }
}
