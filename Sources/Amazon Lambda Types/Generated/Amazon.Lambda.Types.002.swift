import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddLayerVersionPermissionResponse: Hashable, Sendable, JSON.Coded {
        @Named("Statement")
        public var statement: String?
        @Named("RevisionId")
        public var revisionId: String?

        public init(statement: String? = nil, revisionId: String? = nil) {
            self.statement = statement
            self.revisionId = revisionId
        }
    }
}
