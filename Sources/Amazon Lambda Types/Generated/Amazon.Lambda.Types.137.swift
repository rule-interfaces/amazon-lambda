import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckpointUpdatedExecutionState: Hashable, Sendable, JSON.Coded {
        @Named("Operations")
        public var operations: [Amazon.Lambda.Operation]?
        @Named("NextMarker")
        public var nextMarker: String?

        public init(operations: [Amazon.Lambda.Operation]? = nil, nextMarker: String? = nil) {
            self.operations = operations
            self.nextMarker = nextMarker
        }
    }
}
