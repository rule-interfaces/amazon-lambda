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

extension AmazonLambdaContracts.API.Functions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RuntimeManagementConfig: RuntimeManagementConfig.Interface, Sendable {
        public protocol Interface {
            func getRuntimeManagementConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.GetRuntimeManagementConfigQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetRuntimeManagementConfigResponse
            func putRuntimeManagementConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfigQuery,
                _ request: AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfig
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PutRuntimeManagementConfigResponse
        }
    }
}

extension AmazonLambdaContracts.API.Functions.RuntimeManagementConfig: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.GetRuntimeManagementConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2021-07-20/functions"
        \.functionName
        "runtime-management-config"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.GetRuntimeManagementConfigQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.PutRuntimeManagementConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2021-07-20/functions"
        \.functionName
        "runtime-management-config"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfigQuery.self)
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfig.self)
    }
}

extension AmazonLambdaContracts.API.Functions.RuntimeManagementConfig {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRuntimeManagementConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutRuntimeManagementConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutRuntimeManagementConfig: Hashable, Sendable, JSON.Coded {
        @Named("UpdateRuntimeOn")
        public var updateRuntimeOn: AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfig.UpdateRuntimeOn
        @Named("RuntimeVersionArn")
        public var runtimeVersionArn: String?

        public init(updateRuntimeOn: AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfig.UpdateRuntimeOn, runtimeVersionArn: String? = nil) {
            self.updateRuntimeOn = updateRuntimeOn
            self.runtimeVersionArn = runtimeVersionArn
        }
    }
}

extension AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfig.UpdateRuntimeOn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Auto": .auto
            case "Manual": .manual
            case "FunctionUpdate": .functionUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "Auto"
        case .manual: "Manual"
        case .functionUpdate: "FunctionUpdate"
        case .other(let value): value
        }
    }
}

extension AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfig {
    public enum UpdateRuntimeOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case functionUpdate
        case other(String)
    }
}
