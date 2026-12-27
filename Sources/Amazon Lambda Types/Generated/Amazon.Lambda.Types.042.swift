import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapStart: Hashable, Sendable, JSON.Coded {
        @Named("ApplyOn")
        public var applyOn: Amazon.Lambda.SnapStart.ApplyOn?

        public init(applyOn: Amazon.Lambda.SnapStart.ApplyOn? = nil) {
            self.applyOn = applyOn
        }
    }
}

extension Amazon.Lambda.SnapStart.ApplyOn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PublishedVersions": .publishedVersions
            case "None": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .publishedVersions: "PublishedVersions"
        case .none: "None"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.SnapStart {
    public enum ApplyOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case publishedVersions
        case none
        case other(String)
    }
}
