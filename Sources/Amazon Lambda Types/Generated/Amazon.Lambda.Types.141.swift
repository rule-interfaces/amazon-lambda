import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityProvider: Hashable, Sendable, JSON.Coded {
        @Named("CapacityProviderArn")
        public var capacityProviderArn: String
        @Named("State")
        public var state: Amazon.Lambda.CapacityProvider.State
        @Named("VpcConfig")
        public var vpcConfig: Amazon.Lambda.CapacityProviderVpcConfig
        @Named("PermissionsConfig")
        public var permissionsConfig: Amazon.Lambda.CapacityProviderPermissionsConfig
        @Named("InstanceRequirements")
        public var instanceRequirements: Amazon.Lambda.InstanceRequirements?
        @Named("CapacityProviderScalingConfig")
        public var capacityProviderScalingConfig: Amazon.Lambda.CapacityProviderScalingConfig?
        @Named("KmsKeyArn")
        public var kmsKeyArn: String?
        @Named("LastModified")
        public var lastModified: String?
        @Named("PropagateTags")
        public var propagateTags: Amazon.Lambda.PropagateTags?
        @Named("TelemetryConfig")
        public var telemetryConfig: Amazon.Lambda.CapacityProviderTelemetryConfig?

        public init(
            capacityProviderArn: String,
            state: Amazon.Lambda.CapacityProvider.State,
            vpcConfig: Amazon.Lambda.CapacityProviderVpcConfig,
            permissionsConfig: Amazon.Lambda.CapacityProviderPermissionsConfig,
            instanceRequirements: Amazon.Lambda.InstanceRequirements? = nil,
            capacityProviderScalingConfig: Amazon.Lambda.CapacityProviderScalingConfig? = nil,
            kmsKeyArn: String? = nil,
            lastModified: String? = nil,
            propagateTags: Amazon.Lambda.PropagateTags? = nil,
            telemetryConfig: Amazon.Lambda.CapacityProviderTelemetryConfig? = nil
        ) {
            self.capacityProviderArn = capacityProviderArn
            self.state = state
            self.vpcConfig = vpcConfig
            self.permissionsConfig = permissionsConfig
            self.instanceRequirements = instanceRequirements
            self.capacityProviderScalingConfig = capacityProviderScalingConfig
            self.kmsKeyArn = kmsKeyArn
            self.lastModified = lastModified
            self.propagateTags = propagateTags
            self.telemetryConfig = telemetryConfig
        }
    }
}

extension Amazon.Lambda.CapacityProvider.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Active": .active
            case "Failed": .failed
            case "Deleting": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .active: "Active"
        case .failed: "Failed"
        case .deleting: "Deleting"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.CapacityProvider {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case failed
        case deleting
        case other(String)
    }
}
