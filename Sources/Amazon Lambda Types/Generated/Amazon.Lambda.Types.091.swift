import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterCriteria: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.Lambda.Filter]?

        public init(filters: [Amazon.Lambda.Filter]? = nil) {
            self.filters = filters
        }
    }
}
