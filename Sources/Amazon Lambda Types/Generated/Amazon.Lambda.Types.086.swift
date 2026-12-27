import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeSigningPolicies: Hashable, Sendable, JSON.Coded {
        @Named("UntrustedArtifactOnDeployment")
        public var untrustedArtifactOnDeployment: Amazon.Lambda.CodeSigningPolicies.UntrustedArtifactOnDeployment?

        public init(untrustedArtifactOnDeployment: Amazon.Lambda.CodeSigningPolicies.UntrustedArtifactOnDeployment? = nil) {
            self.untrustedArtifactOnDeployment = untrustedArtifactOnDeployment
        }
    }
}

extension Amazon.Lambda.CodeSigningPolicies.UntrustedArtifactOnDeployment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Warn": .warn
            case "Enforce": .enforce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .warn: "Warn"
        case .enforce: "Enforce"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.CodeSigningPolicies {
    public enum UntrustedArtifactOnDeployment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warn
        case enforce
        case other(String)
    }
}
