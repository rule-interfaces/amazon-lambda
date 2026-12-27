import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagsError: Hashable, Sendable, JSON.Coded {
        @Named("ErrorCode")
        public var errorCode: String
        @Named("Message")
        public var message: String

        public init(errorCode: String, message: String) {
            self.errorCode = errorCode
            self.message = message
        }
    }
}
