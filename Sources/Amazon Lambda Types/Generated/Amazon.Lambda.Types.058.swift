import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListVersionsByFunctionResponse: Hashable, Sendable, JSON.Coded {
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("Versions")
        public var versions: [Amazon.Lambda.FunctionConfiguration]?

        public init(nextMarker: String? = nil, versions: [Amazon.Lambda.FunctionConfiguration]? = nil) {
            self.nextMarker = nextMarker
            self.versions = versions
        }
    }
}
