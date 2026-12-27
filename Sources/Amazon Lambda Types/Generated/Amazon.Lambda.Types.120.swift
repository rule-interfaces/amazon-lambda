import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuntimeVersionConfig: Hashable, Sendable, JSON.Coded {
        @Named("RuntimeVersionArn")
        public var runtimeVersionArn: String?
        @Named("Error")
        public var error: Amazon.Lambda.RuntimeVersionError?

        public init(runtimeVersionArn: String? = nil, error: Amazon.Lambda.RuntimeVersionError? = nil) {
            self.runtimeVersionArn = runtimeVersionArn
            self.error = error
        }
    }
}
