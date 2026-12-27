import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFunctionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("Functions")
        public var functions: [Amazon.Lambda.FunctionConfiguration]?

        public init(nextMarker: String? = nil, functions: [Amazon.Lambda.FunctionConfiguration]? = nil) {
            self.nextMarker = nextMarker
            self.functions = functions
        }
    }
}
