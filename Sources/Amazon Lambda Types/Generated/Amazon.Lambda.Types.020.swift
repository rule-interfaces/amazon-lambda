import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAliasesResponse: Hashable, Sendable, JSON.Coded {
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("Aliases")
        public var aliases: [Amazon.Lambda.AliasConfiguration]?

        public init(nextMarker: String? = nil, aliases: [Amazon.Lambda.AliasConfiguration]? = nil) {
            self.nextMarker = nextMarker
            self.aliases = aliases
        }
    }
}
