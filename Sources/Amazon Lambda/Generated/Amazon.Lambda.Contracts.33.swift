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
    public struct ResourcePolicy: ResourcePolicy.Interface, Sendable {
        public protocol Interface {
            func getResourcePolicy(resourceArn: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetResourcePolicyResponse
            func putResourcePolicy(
                resourceArn: String,
                _ request: AmazonLambdaContracts.API.ResourcePolicy.Request.PutResourcePolicy
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PutResourcePolicyResponse
            func deleteResourcePolicy(resourceArn: String, _ query: AmazonLambdaContracts.API.ResourcePolicy.Request.DeleteResourcePolicyQuery) async throws(Amazon.Lambda.Failure)
        }
    }
}

extension AmazonLambdaContracts.API.ResourcePolicy: HTTP.Interface {}

extension AmazonLambdaContracts.API.ResourcePolicy.GetResourcePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2026-07-09/resource-policy"
        \.resourceArn
    }
}

extension AmazonLambdaContracts.API.ResourcePolicy.PutResourcePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2026-07-09/resource-policy"
        \.resourceArn
        HTTP.Body.json(AmazonLambdaContracts.API.ResourcePolicy.Request.PutResourcePolicy.self)
    }
}

extension AmazonLambdaContracts.API.ResourcePolicy.DeleteResourcePolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2026-07-09/resource-policy"
        \.resourceArn
        HTTP.Query.form(AmazonLambdaContracts.API.ResourcePolicy.Request.DeleteResourcePolicyQuery.self)
    }
}

extension AmazonLambdaContracts.API.ResourcePolicy {
    public enum Request {}
}

extension AmazonLambdaContracts.API.ResourcePolicy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("Policy")
        public var policy: String
        @Named("RevisionId")
        public var revisionId: String?

        public init(policy: String, revisionId: String? = nil) {
            self.policy = policy
            self.revisionId = revisionId
        }
    }
}

extension AmazonLambdaContracts.API.ResourcePolicy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteResourcePolicyQuery: Hashable, Sendable, Form.Coded {
        @Named("RevisionId")
        public var revisionId: String?

        public init(revisionId: String? = nil) {
            self.revisionId = revisionId
        }
    }
}
