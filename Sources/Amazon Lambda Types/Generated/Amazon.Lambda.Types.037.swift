import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeadLetterConfig: Hashable, Sendable, JSON.Coded {
        @Named("TargetArn")
        public var targetArn: String?

        public init(targetArn: String? = nil) {
            self.targetArn = targetArn
        }
    }
}
