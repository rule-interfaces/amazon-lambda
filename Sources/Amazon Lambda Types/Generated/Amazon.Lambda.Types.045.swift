import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DurableConfig: Hashable, Sendable, JSON.Coded {
        @Named("KMSKeyArn")
        public var kmsKeyArn: String?
        @Named("RetentionPeriodInDays")
        public var retentionPeriodInDays: Int32?
        @Named("ExecutionTimeout")
        public var executionTimeout: Int32?

        public init(kmsKeyArn: String? = nil, retentionPeriodInDays: Int32? = nil, executionTimeout: Int32? = nil) {
            self.kmsKeyArn = kmsKeyArn
            self.retentionPeriodInDays = retentionPeriodInDays
            self.executionTimeout = executionTimeout
        }
    }
}
