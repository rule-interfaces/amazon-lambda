import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environment: Hashable, Sendable, JSON.Coded {
        @Named("Variables")
        public var variables: [String: String]?

        public init(variables: [String: String]? = nil) {
            self.variables = variables
        }
    }
}

extension Amazon.Lambda.Environment: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "variables": variables.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}
