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
import JSON

extension AmazonLambdaContracts.API.CodeSigningConfigs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Functions: Functions.Interface, Sendable {
        public protocol Interface {
            func listFunctionsByCodeSigningConfig(
                codeSigningConfigArn: String,
                _ query: AmazonLambdaContracts.API.CodeSigningConfigs.Functions.Request.ListFunctionsByCodeSigningConfigQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListFunctionsByCodeSigningConfigResponse
        }
    }
}

extension AmazonLambdaContracts.API.CodeSigningConfigs.Functions: HTTP.Interface {}

extension AmazonLambdaContracts.API.CodeSigningConfigs.Functions.ListFunctionsByCodeSigningConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2020-04-22/code-signing-configs"
        \.codeSigningConfigArn
        "functions"
        HTTP.Query.form(AmazonLambdaContracts.API.CodeSigningConfigs.Functions.Request.ListFunctionsByCodeSigningConfigQuery.self)
    }
}

extension AmazonLambdaContracts.API.CodeSigningConfigs.Functions {
    public enum Request {}
}

extension AmazonLambdaContracts.API.CodeSigningConfigs.Functions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListFunctionsByCodeSigningConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Marker")
        public var marker: String?
        @Named("MaxItems")
        public var maxItems: Int32?

        public init(marker: String? = nil, maxItems: Int32? = nil) {
            self.marker = marker
            self.maxItems = maxItems
        }
    }
}
