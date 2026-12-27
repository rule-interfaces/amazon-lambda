import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextOptions: Hashable, Sendable, JSON.Coded {
        @Named("ReplayChildren")
        public var replayChildren: Bool?

        public init(replayChildren: Bool? = nil) {
            self.replayChildren = replayChildren
        }
    }
}
