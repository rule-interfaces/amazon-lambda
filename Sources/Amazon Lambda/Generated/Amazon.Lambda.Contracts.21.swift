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

extension AmazonLambdaContracts.API.Functions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Urls: Urls.Interface, Sendable {
        public protocol Interface {
            func listFunctionUrlConfigs(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.Urls.Request.ListFunctionUrlConfigsQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListFunctionUrlConfigsResponse
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Urls: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.Urls.ListFunctionUrlConfigs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2021-10-31/functions"
        \.functionName
        "urls"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Urls.Request.ListFunctionUrlConfigsQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Urls {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.Urls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListFunctionUrlConfigsQuery: Hashable, Sendable, Form.Coded {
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
