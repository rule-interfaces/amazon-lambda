import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddPermissionResponse: Hashable, Sendable, JSON.Coded {
        @Named("Statement")
        public var statement: String?

        public init(statement: String? = nil) {
            self.statement = statement
        }
    }
}
