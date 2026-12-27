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

extension AmazonLambdaContracts.API.Layers.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            func getLayerVersionPolicy(layerName: String, versionNumber: Int64) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetLayerVersionPolicyResponse
            func addLayerVersionPermission(
                layerName: String,
                versionNumber: Int64,
                _ query: AmazonLambdaContracts.API.Layers.Versions.Policy.Request.AddLayerVersionPermissionQuery,
                _ request: AmazonLambdaContracts.API.Layers.Versions.Policy.Request.AddLayerVersionPermission
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.AddLayerVersionPermissionResponse
            func removeLayerVersionPermission(
                layerName: String,
                versionNumber: Int64,
                statementId: String,
                _ query: AmazonLambdaContracts.API.Layers.Versions.Policy.Request.RemoveLayerVersionPermissionQuery
            ) async throws(Amazon.Lambda.Failure)
        }
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.Policy: HTTP.Interface {}

extension AmazonLambdaContracts.API.Layers.Versions.Policy.GetLayerVersionPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2018-10-31/layers"
        \.layerName
        "versions"
        \.versionNumber
        "policy"
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.Policy.AddLayerVersionPermission: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2018-10-31/layers"
        \.layerName
        "versions"
        \.versionNumber
        "policy"
        HTTP.Query.form(AmazonLambdaContracts.API.Layers.Versions.Policy.Request.AddLayerVersionPermissionQuery.self)
        HTTP.Body.json(AmazonLambdaContracts.API.Layers.Versions.Policy.Request.AddLayerVersionPermission.self)
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.Policy.RemoveLayerVersionPermission: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2018-10-31/layers"
        \.layerName
        "versions"
        \.versionNumber
        "policy"
        \.statementId
        HTTP.Query.form(AmazonLambdaContracts.API.Layers.Versions.Policy.Request.RemoveLayerVersionPermissionQuery.self)
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.Policy {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Layers.Versions.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddLayerVersionPermissionQuery: Hashable, Sendable, Form.Coded {
        @Named("RevisionId")
        public var revisionId: String?

        public init(revisionId: String? = nil) {
            self.revisionId = revisionId
        }
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddLayerVersionPermission: Hashable, Sendable, JSON.Coded {
        @Named("StatementId")
        public var statementId: String
        @Named("Action")
        public var action: String
        @Named("Principal")
        public var principal: String
        @Named("OrganizationId")
        public var organizationId: String?

        public init(statementId: String, action: String, principal: String, organizationId: String? = nil) {
            self.statementId = statementId
            self.action = action
            self.principal = principal
            self.organizationId = organizationId
        }
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RemoveLayerVersionPermissionQuery: Hashable, Sendable, Form.Coded {
        @Named("RevisionId")
        public var revisionId: String?

        public init(revisionId: String? = nil) {
            self.revisionId = revisionId
        }
    }
}
