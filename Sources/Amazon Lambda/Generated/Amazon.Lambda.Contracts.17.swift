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
    public struct FunctionScalingConfig: FunctionScalingConfig.Interface, Sendable {
        public protocol Interface {
            func getFunctionScalingConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request.GetFunctionScalingConfigQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetFunctionScalingConfigResponse
            func putFunctionScalingConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request.PutFunctionScalingConfigQuery,
                _ request: AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request.PutFunctionScalingConfig
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PutFunctionScalingConfigResponse
        }
    }
}

extension AmazonLambdaContracts.API.Functions.FunctionScalingConfig: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.FunctionScalingConfig.GetFunctionScalingConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2025-11-30/functions"
        \.functionName
        "function-scaling-config"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request.GetFunctionScalingConfigQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.FunctionScalingConfig.PutFunctionScalingConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2025-11-30/functions"
        \.functionName
        "function-scaling-config"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request.PutFunctionScalingConfigQuery.self)
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request.PutFunctionScalingConfig.self)
    }
}

extension AmazonLambdaContracts.API.Functions.FunctionScalingConfig {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFunctionScalingConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String

        public init(qualifier: String) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutFunctionScalingConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String

        public init(qualifier: String) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutFunctionScalingConfig: Hashable, Sendable, JSON.Coded {
        @Named("FunctionScalingConfig")
        public var functionScalingConfig: Amazon.Lambda.FunctionScalingConfig?

        public init(functionScalingConfig: Amazon.Lambda.FunctionScalingConfig? = nil) {
            self.functionScalingConfig = functionScalingConfig
        }
    }
}
