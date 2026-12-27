import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnFailure: Hashable, Sendable, JSON.Coded {
        @Named("Destination")
        public var destination: String?

        public init(destination: String? = nil) {
            self.destination = destination
        }
    }
}
