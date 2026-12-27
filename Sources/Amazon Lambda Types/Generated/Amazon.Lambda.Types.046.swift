import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionRuntimeConfig: Hashable, Sendable, JSON.Coded {
        @Named("RuntimeArn")
        public var runtimeArn: String
        @Named("RuntimeAlias")
        public var runtimeAlias: String

        public init(runtimeArn: String, runtimeAlias: String) {
            self.runtimeArn = runtimeArn
            self.runtimeAlias = runtimeAlias
        }
    }
}
