import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitSucceededDetails: Hashable, Sendable, JSON.Coded {
        @Named("Duration")
        public var duration: Int32?

        public init(duration: Int32? = nil) {
            self.duration = duration
        }
    }
}
