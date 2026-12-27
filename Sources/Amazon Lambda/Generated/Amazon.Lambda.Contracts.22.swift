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
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func listVersionsByFunction(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.Versions.Request.ListVersionsByFunctionQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListVersionsByFunctionResponse
            func publishVersion(
                functionName: String,
                _ request: AmazonLambdaContracts.API.Functions.Versions.Request.PublishVersion
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionConfiguration
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Versions: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.Versions.ListVersionsByFunction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2015-03-31/functions"
        \.functionName
        "versions"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Versions.Request.ListVersionsByFunctionQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Versions.PublishVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2015-03-31/functions"
        \.functionName
        "versions"
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.Versions.Request.PublishVersion.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Versions {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListVersionsByFunctionQuery: Hashable, Sendable, Form.Coded {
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

extension AmazonLambdaContracts.API.Functions.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishVersion: Hashable, Sendable, JSON.Coded {
        @Named("CodeSha256")
        public var codeSha256: String?
        @Named("Description")
        public var description: String?
        @Named("RevisionId")
        public var revisionId: String?
        @Named("PublishTo")
        public var publishTo: String?

        public init(codeSha256: String? = nil, description: String? = nil, revisionId: String? = nil, publishTo: String? = nil) {
            self.codeSha256 = codeSha256
            self.description = description
            self.revisionId = revisionId
            self.publishTo = publishTo
        }
    }
}
