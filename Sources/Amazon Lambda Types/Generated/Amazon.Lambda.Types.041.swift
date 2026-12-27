import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EphemeralStorage: Hashable, Sendable, JSON.Coded {
        @Named("Size")
        public var size: Int32

        public init(size: Int32) {
            self.size = size
        }
    }
}
