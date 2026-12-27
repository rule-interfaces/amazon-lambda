import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceleratorConfig: Hashable, Sendable, JSON.Coded {
        @Named("AcceleratorMemorySize")
        public var acceleratorMemorySize: Int64

        public init(acceleratorMemorySize: Int64) {
            self.acceleratorMemorySize = acceleratorMemorySize
        }
    }
}
