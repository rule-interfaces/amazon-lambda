import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallbackStartedDetails: Hashable, Sendable, JSON.Coded {
        @Named("CallbackId")
        public var callbackId: String
        @Named("HeartbeatTimeout")
        public var heartbeatTimeout: Int32?
        @Named("Timeout")
        public var timeout: Int32?

        public init(callbackId: String, heartbeatTimeout: Int32? = nil, timeout: Int32? = nil) {
            self.callbackId = callbackId
            self.heartbeatTimeout = heartbeatTimeout
            self.timeout = timeout
        }
    }
}
