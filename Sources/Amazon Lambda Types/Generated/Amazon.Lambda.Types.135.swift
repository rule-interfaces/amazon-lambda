import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallbackOptions: Hashable, Sendable, JSON.Coded {
        @Named("TimeoutSeconds")
        public var timeoutSeconds: Int32?
        @Named("HeartbeatTimeoutSeconds")
        public var heartbeatTimeoutSeconds: Int32?

        public init(timeoutSeconds: Int32? = nil, heartbeatTimeoutSeconds: Int32? = nil) {
            self.timeoutSeconds = timeoutSeconds
            self.heartbeatTimeoutSeconds = heartbeatTimeoutSeconds
        }
    }
}
