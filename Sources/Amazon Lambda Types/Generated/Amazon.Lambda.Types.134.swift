import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitOptions: Hashable, Sendable, JSON.Coded {
        @Named("WaitSeconds")
        public var waitSeconds: Int32?

        public init(waitSeconds: Int32? = nil) {
            self.waitSeconds = waitSeconds
        }
    }
}
