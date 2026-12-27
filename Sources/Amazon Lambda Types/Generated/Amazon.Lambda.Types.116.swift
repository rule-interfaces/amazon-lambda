import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TracingConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("Mode")
        public var mode: Amazon.Lambda.TracingConfigResponse.Mode?

        public init(mode: Amazon.Lambda.TracingConfigResponse.Mode? = nil) {
            self.mode = mode
        }
    }
}

extension Amazon.Lambda.TracingConfigResponse.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "PassThrough": .passThrough
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .passThrough: "PassThrough"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.TracingConfigResponse {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case passThrough
        case other(String)
    }
}
