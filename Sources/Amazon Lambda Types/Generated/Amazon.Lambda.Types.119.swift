import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapStartResponse: Hashable, Sendable, JSON.Coded {
        @Named("ApplyOn")
        public var applyOn: Amazon.Lambda.SnapStartResponse.ApplyOn?
        @Named("OptimizationStatus")
        public var optimizationStatus: Amazon.Lambda.SnapStartResponse.OptimizationStatus?

        public init(applyOn: Amazon.Lambda.SnapStartResponse.ApplyOn? = nil, optimizationStatus: Amazon.Lambda.SnapStartResponse.OptimizationStatus? = nil) {
            self.applyOn = applyOn
            self.optimizationStatus = optimizationStatus
        }
    }
}

extension Amazon.Lambda.SnapStartResponse.ApplyOn {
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

extension Amazon.Lambda.SnapStartResponse.OptimizationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "On": .on
            case "Off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "On"
        case .off: "Off"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.SnapStartResponse {
    public enum ApplyOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case publishedVersions
        case none
        case other(String)
    }
}

extension Amazon.Lambda.SnapStartResponse {
    public enum OptimizationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}
