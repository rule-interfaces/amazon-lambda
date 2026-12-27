import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityProviderTelemetryConfig: Hashable, Sendable, JSON.Coded {
        @Named("LoggingConfig")
        public var loggingConfig: Amazon.Lambda.CapacityProviderLoggingConfig?

        public init(loggingConfig: Amazon.Lambda.CapacityProviderLoggingConfig? = nil) {
            self.loggingConfig = loggingConfig
        }
    }
}
