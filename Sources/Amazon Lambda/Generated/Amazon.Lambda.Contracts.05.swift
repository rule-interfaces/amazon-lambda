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
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            func getPolicy(functionName: String, _ query: AmazonLambdaContracts.API.Functions.Policy.Request.GetPolicyQuery) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetPolicyResponse
            func addPermission(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.Policy.Request.AddPermissionQuery,
                _ request: AmazonLambdaContracts.API.Functions.Policy.Request.AddPermission
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.AddPermissionResponse
            func removePermission(functionName: String, statementId: String, _ query: AmazonLambdaContracts.API.Functions.Policy.Request.RemovePermissionQuery) async throws(Amazon.Lambda.Failure)
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Policy: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.Policy.GetPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2015-03-31/functions"
        \.functionName
        "policy"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Policy.Request.GetPolicyQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Policy.AddPermission: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2015-03-31/functions"
        \.functionName
        "policy"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Policy.Request.AddPermissionQuery.self)
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.Policy.Request.AddPermission.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Policy.RemovePermission: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2015-03-31/functions"
        \.functionName
        "policy"
        \.statementId
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Policy.Request.RemovePermissionQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Policy {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPolicyQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddPermissionQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddPermission: Hashable, Sendable, JSON.Coded {
        @Named("StatementId")
        public var statementId: String
        @Named("Action")
        public var action: String
        @Named("Principal")
        public var principal: String
        @Named("SourceArn")
        public var sourceArn: String?
        @Named("FunctionUrlAuthType")
        public var functionUrlAuthType: AmazonLambdaContracts.API.Functions.Policy.Request.AddPermission.FunctionUrlAuthType?
        @Named("InvokedViaFunctionUrl")
        public var invokedViaFunctionUrl: Bool?
        @Named("SourceAccount")
        public var sourceAccount: String?
        @Named("EventSourceToken")
        public var eventSourceToken: String?
        @Named("RevisionId")
        public var revisionId: String?
        @Named("PrincipalOrgID")
        public var principalOrgId: String?

        public init(
            statementId: String,
            action: String,
            principal: String,
            sourceArn: String? = nil,
            functionUrlAuthType: AmazonLambdaContracts.API.Functions.Policy.Request.AddPermission.FunctionUrlAuthType? = nil,
            invokedViaFunctionUrl: Bool? = nil,
            sourceAccount: String? = nil,
            eventSourceToken: String? = nil,
            revisionId: String? = nil,
            principalOrgId: String? = nil
        ) {
            self.statementId = statementId
            self.action = action
            self.principal = principal
            self.sourceArn = sourceArn
            self.functionUrlAuthType = functionUrlAuthType
            self.invokedViaFunctionUrl = invokedViaFunctionUrl
            self.sourceAccount = sourceAccount
            self.eventSourceToken = eventSourceToken
            self.revisionId = revisionId
            self.principalOrgId = principalOrgId
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RemovePermissionQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?
        @Named("RevisionId")
        public var revisionId: String?

        public init(qualifier: String? = nil, revisionId: String? = nil) {
            self.qualifier = qualifier
            self.revisionId = revisionId
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Policy.Request.AddPermission.FunctionUrlAuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "AWS_IAM": .awsIam
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .awsIam: "AWS_IAM"
        case .other(let value): value
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Policy.Request.AddPermission {
    public enum FunctionUrlAuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case awsIam
        case other(String)
    }
}
