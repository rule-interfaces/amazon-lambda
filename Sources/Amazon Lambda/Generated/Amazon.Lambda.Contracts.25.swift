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

extension AmazonLambdaContracts.API.DurableExecutions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func getDurableExecutionHistory(
                durableExecutionArn: String,
                _ query: AmazonLambdaContracts.API.DurableExecutions.History.Request.GetDurableExecutionHistoryQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetDurableExecutionHistoryResponse
        }
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.History: HTTP.Interface {}

extension AmazonLambdaContracts.API.DurableExecutions.History.GetDurableExecutionHistory: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2025-12-01/durable-executions"
        \.durableExecutionArn
        "history"
        HTTP.Query.form(AmazonLambdaContracts.API.DurableExecutions.History.Request.GetDurableExecutionHistoryQuery.self)
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.History {
    public enum Request {}
}

extension AmazonLambdaContracts.API.DurableExecutions.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDurableExecutionHistoryQuery: Hashable, Sendable, Form.Coded {
        @Named("IncludeExecutionData")
        public var includeExecutionData: Bool?
        @Named("MaxItems")
        public var maxItems: Int32?
        @Named("Marker")
        public var marker: String?
        @Named("ReverseOrder")
        public var reverseOrder: Bool?

        public init(includeExecutionData: Bool? = nil, maxItems: Int32? = nil, marker: String? = nil, reverseOrder: Bool? = nil) {
            self.includeExecutionData = includeExecutionData
            self.maxItems = maxItems
            self.marker = marker
            self.reverseOrder = reverseOrder
        }
    }
}
