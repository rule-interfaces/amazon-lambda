import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFunctionResponse: Hashable, Sendable, JSON.Coded {
        @Named("Configuration")
        public var configuration: Amazon.Lambda.FunctionConfiguration?
        @Named("Code")
        public var code: Amazon.Lambda.FunctionCodeLocation?
        @Named("Tags")
        public var tags: [String: String]?
        @Named("TagsError")
        public var tagsError: Amazon.Lambda.TagsError?
        @Named("Concurrency")
        public var concurrency: Amazon.Lambda.Concurrency?

        @inline(never)
        public init(
            configuration: Amazon.Lambda.FunctionConfiguration? = nil,
            code: Amazon.Lambda.FunctionCodeLocation? = nil,
            tags: [String: String]? = nil,
            tagsError: Amazon.Lambda.TagsError? = nil,
            concurrency: Amazon.Lambda.Concurrency? = nil
        ) {
            self.configuration = configuration
            self.code = code
            self.tags = tags
            self.tagsError = tagsError
            self.concurrency = concurrency
        }
    }
}
