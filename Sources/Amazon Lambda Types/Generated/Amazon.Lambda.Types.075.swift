import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceRequirements: Hashable, Sendable, JSON.Coded {
        @Named("Architectures")
        public var architectures: [Amazon.Lambda.InstanceRequirements.Architectures]?
        @Named("AllowedInstanceTypes")
        public var allowedInstanceTypes: [String]?
        @Named("ExcludedInstanceTypes")
        public var excludedInstanceTypes: [String]?

        public init(architectures: [Amazon.Lambda.InstanceRequirements.Architectures]? = nil, allowedInstanceTypes: [String]? = nil, excludedInstanceTypes: [String]? = nil) {
            self.architectures = architectures
            self.allowedInstanceTypes = allowedInstanceTypes
            self.excludedInstanceTypes = excludedInstanceTypes
        }
    }
}

extension Amazon.Lambda.InstanceRequirements.Architectures {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "x86_64": .x8664
            case "arm64": .arm64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .x8664: "x86_64"
        case .arm64: "arm64"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.InstanceRequirements {
    public enum Architectures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case x8664
        case arm64
        case other(String)
    }
}
