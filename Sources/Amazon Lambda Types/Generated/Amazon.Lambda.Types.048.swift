import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFunctionRecursionConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("RecursiveLoop")
        public var recursiveLoop: Amazon.Lambda.GetFunctionRecursionConfigResponse.RecursiveLoop?

        public init(recursiveLoop: Amazon.Lambda.GetFunctionRecursionConfigResponse.RecursiveLoop? = nil) {
            self.recursiveLoop = recursiveLoop
        }
    }
}

extension Amazon.Lambda.GetFunctionRecursionConfigResponse.RecursiveLoop {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Allow": .allow
            case "Terminate": .terminate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "Allow"
        case .terminate: "Terminate"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.GetFunctionRecursionConfigResponse {
    public enum RecursiveLoop: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case terminate
        case other(String)
    }
}
