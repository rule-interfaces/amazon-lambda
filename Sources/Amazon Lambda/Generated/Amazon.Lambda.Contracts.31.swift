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
    public struct CodeSigningConfigs: CodeSigningConfigs.Interface, Sendable {
        public protocol Interface {
            var functions: AmazonLambdaContracts.API.CodeSigningConfigs.Functions { get }
            func listCodeSigningConfigs(
                _ query: AmazonLambdaContracts.API.CodeSigningConfigs.Request.ListCodeSigningConfigsQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListCodeSigningConfigsResponse
            func createCodeSigningConfig(
                _ request: AmazonLambdaContracts.API.CodeSigningConfigs.Request.CreateCodeSigningConfig
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.CreateCodeSigningConfigResponse
            func getCodeSigningConfig(codeSigningConfigArn: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetCodeSigningConfigResponse
            func updateCodeSigningConfig(
                codeSigningConfigArn: String,
                _ request: AmazonLambdaContracts.API.CodeSigningConfigs.Request.UpdateCodeSigningConfig
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.UpdateCodeSigningConfigResponse
            func deleteCodeSigningConfig(codeSigningConfigArn: String) async throws(Amazon.Lambda.Failure)
        }
    }
}

extension AmazonLambdaContracts.API.CodeSigningConfigs: HTTP.Interface {}

extension AmazonLambdaContracts.API.CodeSigningConfigs.ListCodeSigningConfigs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2020-04-22/code-signing-configs"
        HTTP.Query.form(AmazonLambdaContracts.API.CodeSigningConfigs.Request.ListCodeSigningConfigsQuery.self)
    }
}

extension AmazonLambdaContracts.API.CodeSigningConfigs.CreateCodeSigningConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2020-04-22/code-signing-configs"
        HTTP.Body.json(AmazonLambdaContracts.API.CodeSigningConfigs.Request.CreateCodeSigningConfig.self)
    }
}

extension AmazonLambdaContracts.API.CodeSigningConfigs.GetCodeSigningConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2020-04-22/code-signing-configs"
        \.codeSigningConfigArn
    }
}

extension AmazonLambdaContracts.API.CodeSigningConfigs.UpdateCodeSigningConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2020-04-22/code-signing-configs"
        \.codeSigningConfigArn
        HTTP.Body.json(AmazonLambdaContracts.API.CodeSigningConfigs.Request.UpdateCodeSigningConfig.self)
    }
}

extension AmazonLambdaContracts.API.CodeSigningConfigs.DeleteCodeSigningConfig: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2020-04-22/code-signing-configs"
        \.codeSigningConfigArn
    }
}

extension AmazonLambdaContracts.API.CodeSigningConfigs {
    public enum Request {}
}

extension AmazonLambdaContracts.API.CodeSigningConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListCodeSigningConfigsQuery: Hashable, Sendable, Form.Coded {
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

extension AmazonLambdaContracts.API.CodeSigningConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCodeSigningConfig: Hashable, Sendable, JSON.Coded {
        @Named("AllowedPublishers")
        public var allowedPublishers: Amazon.Lambda.AllowedPublishers
        @Named("Description")
        public var description: String?
        @Named("CodeSigningPolicies")
        public var codeSigningPolicies: Amazon.Lambda.CodeSigningPolicies?
        @Named("Tags")
        public var tags: [String: String]?

        public init(allowedPublishers: Amazon.Lambda.AllowedPublishers, description: String? = nil, codeSigningPolicies: Amazon.Lambda.CodeSigningPolicies? = nil, tags: [String: String]? = nil) {
            self.allowedPublishers = allowedPublishers
            self.description = description
            self.codeSigningPolicies = codeSigningPolicies
            self.tags = tags
        }
    }
}

extension AmazonLambdaContracts.API.CodeSigningConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCodeSigningConfig: Hashable, Sendable, JSON.Coded {
        @Named("Description")
        public var description: String?
        @Named("AllowedPublishers")
        public var allowedPublishers: Amazon.Lambda.AllowedPublishers?
        @Named("CodeSigningPolicies")
        public var codeSigningPolicies: Amazon.Lambda.CodeSigningPolicies?

        public init(description: String? = nil, allowedPublishers: Amazon.Lambda.AllowedPublishers? = nil, codeSigningPolicies: Amazon.Lambda.CodeSigningPolicies? = nil) {
            self.description = description
            self.allowedPublishers = allowedPublishers
            self.codeSigningPolicies = codeSigningPolicies
        }
    }
}
