import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionEventInvokeConfig: Hashable, Sendable, JSON.Coded {
        @Named("LastModified")
        public var lastModified: Double?
        @Named("FunctionArn")
        public var functionArn: String?
        @Named("MaximumRetryAttempts")
        public var maximumRetryAttempts: Int32?
        @Named("MaximumEventAgeInSeconds")
        public var maximumEventAgeInSeconds: Int32?
        @Named("DestinationConfig")
        public var destinationConfig: Amazon.Lambda.DestinationConfig?

        public init(
            lastModified: Double? = nil,
            functionArn: String? = nil,
            maximumRetryAttempts: Int32? = nil,
            maximumEventAgeInSeconds: Int32? = nil,
            destinationConfig: Amazon.Lambda.DestinationConfig? = nil
        ) {
            self.lastModified = lastModified
            self.functionArn = functionArn
            self.maximumRetryAttempts = maximumRetryAttempts
            self.maximumEventAgeInSeconds = maximumEventAgeInSeconds
            self.destinationConfig = destinationConfig
        }
    }
}
