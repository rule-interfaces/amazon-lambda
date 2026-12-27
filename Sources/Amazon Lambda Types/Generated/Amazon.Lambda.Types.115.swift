import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentResponse: Hashable, Sendable, JSON.Coded {
        @Named("Variables")
        public var variables: [String: String]?
        @Named("Error")
        public var error: Amazon.Lambda.EnvironmentError?

        public init(variables: [String: String]? = nil, error: Amazon.Lambda.EnvironmentError? = nil) {
            self.variables = variables
            self.error = error
        }
    }
}

extension Amazon.Lambda.EnvironmentResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "variables": variables.map { _ in "hidden" } as Any,
                "error": error as Any,
            ],
            displayStyle: .struct
        )
    }
}
