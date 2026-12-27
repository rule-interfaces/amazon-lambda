public import Amazon_Lambda_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonLambdaContracts.API.Functions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeSigningConfig: CodeSigningConfig.Interface, Sendable {
        public protocol Interface {
            func getFunctionCodeSigningConfig(functionName: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetFunctionCodeSigningConfigResponse
            func putFunctionCodeSigningConfig(
                functionName: String,
                _ request: AmazonLambdaContracts.API.Functions.CodeSigningConfig.Request.PutFunctionCodeSigningConfig
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PutFunctionCodeSigningConfigResponse
            func deleteFunctionCodeSigningConfig(functionName: String) async throws(Amazon.Lambda.Failure)
        }
    }
}

extension AmazonLambdaContracts.API.Functions.CodeSigningConfig: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.CodeSigningConfig.GetFunctionCodeSigningConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2020-06-30/functions"
        \.functionName
        "code-signing-config"
    }
}

extension AmazonLambdaContracts.API.Functions.CodeSigningConfig.PutFunctionCodeSigningConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2020-06-30/functions"
        \.functionName
        "code-signing-config"
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.CodeSigningConfig.Request.PutFunctionCodeSigningConfig.self)
    }
}

extension AmazonLambdaContracts.API.Functions.CodeSigningConfig.DeleteFunctionCodeSigningConfig: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2020-06-30/functions"
        \.functionName
        "code-signing-config"
    }
}

extension AmazonLambdaContracts.API.Functions.CodeSigningConfig {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.CodeSigningConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutFunctionCodeSigningConfig: Hashable, Sendable, JSON.Coded {
        @Named("CodeSigningConfigArn")
        public var codeSigningConfigArn: String

        public init(codeSigningConfigArn: String) {
            self.codeSigningConfigArn = codeSigningConfigArn
        }
    }
}
