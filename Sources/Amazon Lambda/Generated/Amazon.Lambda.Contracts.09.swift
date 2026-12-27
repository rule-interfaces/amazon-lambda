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
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            func listAliases(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.Aliases.Request.ListAliasesQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListAliasesResponse
            func createAlias(functionName: String, _ request: AmazonLambdaContracts.API.Functions.Aliases.Request.CreateAlias) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.AliasConfiguration
            func getAlias(functionName: String, name: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.AliasConfiguration
            func updateAlias(
                functionName: String,
                name: String,
                _ request: AmazonLambdaContracts.API.Functions.Aliases.Request.UpdateAlias
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.AliasConfiguration
            func deleteAlias(functionName: String, name: String) async throws(Amazon.Lambda.Failure)
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Aliases: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.Aliases.ListAliases: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2015-03-31/functions"
        \.functionName
        "aliases"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Aliases.Request.ListAliasesQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Aliases.CreateAlias: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2015-03-31/functions"
        \.functionName
        "aliases"
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.Aliases.Request.CreateAlias.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Aliases.GetAlias: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2015-03-31/functions"
        \.functionName
        "aliases"
        \.name
    }
}

extension AmazonLambdaContracts.API.Functions.Aliases.UpdateAlias: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2015-03-31/functions"
        \.functionName
        "aliases"
        \.name
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.Aliases.Request.UpdateAlias.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Aliases.DeleteAlias: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2015-03-31/functions"
        \.functionName
        "aliases"
        \.name
    }
}

extension AmazonLambdaContracts.API.Functions.Aliases {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.Aliases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAliasesQuery: Hashable, Sendable, Form.Coded {
        @Named("FunctionVersion")
        public var functionVersion: String?
        @Named("Marker")
        public var marker: String?
        @Named("MaxItems")
        public var maxItems: Int32?

        public init(functionVersion: String? = nil, marker: String? = nil, maxItems: Int32? = nil) {
            self.functionVersion = functionVersion
            self.marker = marker
            self.maxItems = maxItems
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAlias: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("FunctionVersion")
        public var functionVersion: String
        @Named("Description")
        public var description: String?
        @Named("RoutingConfig")
        public var routingConfig: Amazon.Lambda.AliasRoutingConfiguration?

        public init(name: String, functionVersion: String, description: String? = nil, routingConfig: Amazon.Lambda.AliasRoutingConfiguration? = nil) {
            self.name = name
            self.functionVersion = functionVersion
            self.description = description
            self.routingConfig = routingConfig
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAlias: Hashable, Sendable, JSON.Coded {
        @Named("FunctionVersion")
        public var functionVersion: String?
        @Named("Description")
        public var description: String?
        @Named("RoutingConfig")
        public var routingConfig: Amazon.Lambda.AliasRoutingConfiguration?
        @Named("RevisionId")
        public var revisionId: String?

        public init(functionVersion: String? = nil, description: String? = nil, routingConfig: Amazon.Lambda.AliasRoutingConfiguration? = nil, revisionId: String? = nil) {
            self.functionVersion = functionVersion
            self.description = description
            self.routingConfig = routingConfig
            self.revisionId = revisionId
        }
    }
}
