import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasRoutingConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("AdditionalVersionWeights")
        public var additionalVersionWeights: [String: Double]?

        public init(additionalVersionWeights: [String: Double]? = nil) {
            self.additionalVersionWeights = additionalVersionWeights
        }
    }
}
