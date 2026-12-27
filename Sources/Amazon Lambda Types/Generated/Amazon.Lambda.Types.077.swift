import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropagateTags: Hashable, Sendable, JSON.Coded {
        @Named("Mode")
        public var mode: Amazon.Lambda.PropagateTags.Mode?
        @Named("ExplicitTags")
        public var explicitTags: [String: String]?

        public init(mode: Amazon.Lambda.PropagateTags.Mode? = nil, explicitTags: [String: String]? = nil) {
            self.mode = mode
            self.explicitTags = explicitTags
        }
    }
}

extension Amazon.Lambda.PropagateTags.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "None": .none
            case "Explicit": .explicit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "None"
        case .explicit: "Explicit"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.PropagateTags {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case explicit
        case other(String)
    }
}
