import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityProviderScalingConfig: Hashable, Sendable, JSON.Coded {
        @Named("MaxVCpuCount")
        public var maxVCpuCount: Int32?
        @Named("ScalingMode")
        public var scalingMode: Amazon.Lambda.CapacityProviderScalingConfig.ScalingMode?
        @Named("ScalingPolicies")
        public var scalingPolicies: [Amazon.Lambda.TargetTrackingScalingPolicy]?

        public init(maxVCpuCount: Int32? = nil, scalingMode: Amazon.Lambda.CapacityProviderScalingConfig.ScalingMode? = nil, scalingPolicies: [Amazon.Lambda.TargetTrackingScalingPolicy]? = nil) {
            self.maxVCpuCount = maxVCpuCount
            self.scalingMode = scalingMode
            self.scalingPolicies = scalingPolicies
        }
    }
}

extension Amazon.Lambda.CapacityProviderScalingConfig.ScalingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Auto": .auto
            case "Manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "Auto"
        case .manual: "Manual"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.CapacityProviderScalingConfig {
    public enum ScalingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}
