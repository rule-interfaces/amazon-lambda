import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvocationCompletedDetails: Hashable, Sendable, JSON.Coded {
        @Named("StartTimestamp")
        public var startTimestamp: Double
        @Named("EndTimestamp")
        public var endTimestamp: Double
        @Named("RequestId")
        public var requestId: String
        @Named("Error")
        public var error: Amazon.Lambda.EventError?

        public init(startTimestamp: Double, endTimestamp: Double, requestId: String, error: Amazon.Lambda.EventError? = nil) {
            self.startTimestamp = startTimestamp
            self.endTimestamp = endTimestamp
            self.requestId = requestId
            self.error = error
        }
    }
}
