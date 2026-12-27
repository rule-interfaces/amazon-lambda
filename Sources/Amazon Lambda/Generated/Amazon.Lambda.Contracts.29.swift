public import Amazon_Lambda_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonLambdaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CapacityProviders: CapacityProviders.Interface, Sendable {
        public protocol Interface {
            var functionVersions: AmazonLambdaContracts.API.CapacityProviders.FunctionVersions { get }
            func listCapacityProviders(
                _ query: AmazonLambdaContracts.API.CapacityProviders.Request.ListCapacityProvidersQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListCapacityProvidersResponse
            func createCapacityProvider(
                _ request: AmazonLambdaContracts.API.CapacityProviders.Request.CreateCapacityProvider
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.CreateCapacityProviderResponse
            func getCapacityProvider(capacityProviderName: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetCapacityProviderResponse
            func updateCapacityProvider(
                capacityProviderName: String,
                _ request: AmazonLambdaContracts.API.CapacityProviders.Request.UpdateCapacityProvider
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.UpdateCapacityProviderResponse
            func deleteCapacityProvider(capacityProviderName: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.DeleteCapacityProviderResponse
        }
    }
}

extension AmazonLambdaContracts.API.CapacityProviders: HTTP.Interface {}

extension AmazonLambdaContracts.API.CapacityProviders.ListCapacityProviders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2025-11-30/capacity-providers"
        HTTP.Query.form(AmazonLambdaContracts.API.CapacityProviders.Request.ListCapacityProvidersQuery.self)
    }
}

extension AmazonLambdaContracts.API.CapacityProviders.CreateCapacityProvider: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2025-11-30/capacity-providers"
        HTTP.Body.json(AmazonLambdaContracts.API.CapacityProviders.Request.CreateCapacityProvider.self)
    }
}

extension AmazonLambdaContracts.API.CapacityProviders.GetCapacityProvider: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2025-11-30/capacity-providers"
        \.capacityProviderName
    }
}

extension AmazonLambdaContracts.API.CapacityProviders.UpdateCapacityProvider: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2025-11-30/capacity-providers"
        \.capacityProviderName
        HTTP.Body.json(AmazonLambdaContracts.API.CapacityProviders.Request.UpdateCapacityProvider.self)
    }
}

extension AmazonLambdaContracts.API.CapacityProviders.DeleteCapacityProvider: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2025-11-30/capacity-providers"
        \.capacityProviderName
    }
}

extension AmazonLambdaContracts.API.CapacityProviders {
    public enum Request {}
}

extension AmazonLambdaContracts.API.CapacityProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListCapacityProvidersQuery: Hashable, Sendable, Form.Coded {
        @Named("State")
        public var state: AmazonLambdaContracts.API.CapacityProviders.Request.ListCapacityProvidersQuery.State?
        @Named("Marker")
        public var marker: String?
        @Named("MaxItems")
        public var maxItems: Int32?

        public init(state: AmazonLambdaContracts.API.CapacityProviders.Request.ListCapacityProvidersQuery.State? = nil, marker: String? = nil, maxItems: Int32? = nil) {
            self.state = state
            self.marker = marker
            self.maxItems = maxItems
        }
    }
}

extension AmazonLambdaContracts.API.CapacityProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCapacityProvider: Hashable, Sendable, JSON.Coded {
        @Named("CapacityProviderName")
        public var capacityProviderName: String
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
        @Named("Tags")
        public var tags: [String: String]?
        @Named("PropagateTags")
        public var propagateTags: Amazon.Lambda.PropagateTags?
        @Named("TelemetryConfig")
        public var telemetryConfig: Amazon.Lambda.CapacityProviderTelemetryConfig?

        public init(
            capacityProviderName: String,
            vpcConfig: Amazon.Lambda.CapacityProviderVpcConfig,
            permissionsConfig: Amazon.Lambda.CapacityProviderPermissionsConfig,
            instanceRequirements: Amazon.Lambda.InstanceRequirements? = nil,
            capacityProviderScalingConfig: Amazon.Lambda.CapacityProviderScalingConfig? = nil,
            kmsKeyArn: String? = nil,
            tags: [String: String]? = nil,
            propagateTags: Amazon.Lambda.PropagateTags? = nil,
            telemetryConfig: Amazon.Lambda.CapacityProviderTelemetryConfig? = nil
        ) {
            self.capacityProviderName = capacityProviderName
            self.vpcConfig = vpcConfig
            self.permissionsConfig = permissionsConfig
            self.instanceRequirements = instanceRequirements
            self.capacityProviderScalingConfig = capacityProviderScalingConfig
            self.kmsKeyArn = kmsKeyArn
            self.tags = tags
            self.propagateTags = propagateTags
            self.telemetryConfig = telemetryConfig
        }
    }
}

extension AmazonLambdaContracts.API.CapacityProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCapacityProvider: Hashable, Sendable, JSON.Coded {
        @Named("CapacityProviderScalingConfig")
        public var capacityProviderScalingConfig: Amazon.Lambda.CapacityProviderScalingConfig?
        @Named("PropagateTags")
        public var propagateTags: Amazon.Lambda.PropagateTags?
        @Named("TelemetryConfig")
        public var telemetryConfig: Amazon.Lambda.CapacityProviderTelemetryConfig?

        public init(
            capacityProviderScalingConfig: Amazon.Lambda.CapacityProviderScalingConfig? = nil,
            propagateTags: Amazon.Lambda.PropagateTags? = nil,
            telemetryConfig: Amazon.Lambda.CapacityProviderTelemetryConfig? = nil
        ) {
            self.capacityProviderScalingConfig = capacityProviderScalingConfig
            self.propagateTags = propagateTags
            self.telemetryConfig = telemetryConfig
        }
    }
}

extension AmazonLambdaContracts.API.CapacityProviders.Request.ListCapacityProvidersQuery.State {
    public var description: String { rawValue }
}

extension AmazonLambdaContracts.API.CapacityProviders.Request.ListCapacityProvidersQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "Pending"
        case active = "Active"
        case failed = "Failed"
        case deleting = "Deleting"
    }
}
