import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetTrackingScalingPolicy: Hashable, Sendable, JSON.Coded {
        @Named("PredefinedMetricType")
        public var predefinedMetricType: Amazon.Lambda.TargetTrackingScalingPolicy.PredefinedMetricType
        @Named("TargetValue")
        public var targetValue: Double

        public init(predefinedMetricType: Amazon.Lambda.TargetTrackingScalingPolicy.PredefinedMetricType, targetValue: Double) {
            self.predefinedMetricType = predefinedMetricType
            self.targetValue = targetValue
        }
    }
}

extension Amazon.Lambda.TargetTrackingScalingPolicy.PredefinedMetricType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LambdaCapacityProviderAverageCPUUtilization": .lambdaCapacityProviderAverageCpuUtilization
            case "LambdaCapacityProviderAverageGPUUtilization": .lambdaCapacityProviderAverageGpuUtilization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lambdaCapacityProviderAverageCpuUtilization: "LambdaCapacityProviderAverageCPUUtilization"
        case .lambdaCapacityProviderAverageGpuUtilization: "LambdaCapacityProviderAverageGPUUtilization"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.TargetTrackingScalingPolicy {
    public enum PredefinedMetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lambdaCapacityProviderAverageCpuUtilization
        case lambdaCapacityProviderAverageGpuUtilization
        case other(String)
    }
}
