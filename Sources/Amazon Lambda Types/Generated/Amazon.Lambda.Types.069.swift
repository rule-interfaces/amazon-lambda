import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDurableExecutionResponse: Hashable, Sendable, JSON.Coded {
        @Named("DeletionRequestTimestamp")
        public var deletionRequestTimestamp: Double

        public init(deletionRequestTimestamp: Double) {
            self.deletionRequestTimestamp = deletionRequestTimestamp
        }
    }
}
