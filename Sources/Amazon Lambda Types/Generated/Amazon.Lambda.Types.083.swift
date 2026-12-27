import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFunctionsByCodeSigningConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("FunctionArns")
        public var functionArns: [String]?

        public init(nextMarker: String? = nil, functionArns: [String]? = nil) {
            self.nextMarker = nextMarker
            self.functionArns = functionArns
        }
    }
}
