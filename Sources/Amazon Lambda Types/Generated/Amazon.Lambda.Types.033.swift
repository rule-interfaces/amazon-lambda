import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationConfig: Hashable, Sendable, JSON.Coded {
        @Named("OnSuccess")
        public var onSuccess: Amazon.Lambda.OnSuccess?
        @Named("OnFailure")
        public var onFailure: Amazon.Lambda.OnFailure?

        public init(onSuccess: Amazon.Lambda.OnSuccess? = nil, onFailure: Amazon.Lambda.OnFailure? = nil) {
            self.onSuccess = onSuccess
            self.onFailure = onFailure
        }
    }
}
