import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("Pattern")
        public var pattern: String?

        public init(pattern: String? = nil) {
            self.pattern = pattern
        }
    }
}
