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

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func listFunctionEventInvokeConfigs(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.EventInvokeConfig.List.Request.ListFunctionEventInvokeConfigsQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListFunctionEventInvokeConfigsResponse
        }
    }
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.List: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.List.ListFunctionEventInvokeConfigs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2019-09-25/functions"
        \.functionName
        "event-invoke-config/list"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.EventInvokeConfig.List.Request.ListFunctionEventInvokeConfigsQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.List {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListFunctionEventInvokeConfigsQuery: Hashable, Sendable, Form.Coded {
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
