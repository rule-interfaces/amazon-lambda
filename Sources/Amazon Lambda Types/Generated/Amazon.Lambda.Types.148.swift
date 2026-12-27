import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountLimit: Hashable, Sendable, JSON.Coded {
        @Named("TotalCodeSize")
        public var totalCodeSize: Int64?
        @Named("CodeSizeUnzipped")
        public var codeSizeUnzipped: Int64?
        @Named("CodeSizeZipped")
        public var codeSizeZipped: Int64?
        @Named("ConcurrentExecutions")
        public var concurrentExecutions: Int32?
        @Named("UnreservedConcurrentExecutions")
        public var unreservedConcurrentExecutions: Int32?

        public init(totalCodeSize: Int64? = nil, codeSizeUnzipped: Int64? = nil, codeSizeZipped: Int64? = nil, concurrentExecutions: Int32? = nil, unreservedConcurrentExecutions: Int32? = nil) {
            self.totalCodeSize = totalCodeSize
            self.codeSizeUnzipped = codeSizeUnzipped
            self.codeSizeZipped = codeSizeZipped
            self.concurrentExecutions = concurrentExecutions
            self.unreservedConcurrentExecutions = unreservedConcurrentExecutions
        }
    }
}
