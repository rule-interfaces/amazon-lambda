public import Amazon_Lambda_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension AmazonLambdaContracts.API.Functions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DurableExecutions: DurableExecutions.Interface, Sendable {
        public protocol Interface {
            var stop: AmazonLambdaContracts.API.Functions.DurableExecutions.Stop { get }
            func listDurableExecutionsByFunction(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.DurableExecutions.Request.ListDurableExecutionsByFunctionQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListDurableExecutionsByFunctionResponse
        }
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutions: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.DurableExecutions.ListDurableExecutionsByFunction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2025-12-01/functions"
        \.functionName
        "durable-executions"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.DurableExecutions.Request.ListDurableExecutionsByFunctionQuery.self).atLeast(1, "Statuses") { $0.statuses?.count }
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutions {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.DurableExecutions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListDurableExecutionsByFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?
        @Named("DurableExecutionName")
        public var durableExecutionName: String?
        @Named("Statuses")
        public var statuses: [AmazonLambdaContracts.API.Functions.DurableExecutions.Request.ListDurableExecutionsByFunctionQuery.Statuses]?
        @Named("StartedAfter")
        public var startedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("StartedBefore")
        public var startedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ReverseOrder")
        public var reverseOrder: Bool?
        @Named("Marker")
        public var marker: String?
        @Named("MaxItems")
        public var maxItems: Int32?

        public init(
            qualifier: String? = nil,
            durableExecutionName: String? = nil,
            statuses: [AmazonLambdaContracts.API.Functions.DurableExecutions.Request.ListDurableExecutionsByFunctionQuery.Statuses]? = nil,
            startedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reverseOrder: Bool? = nil,
            marker: String? = nil,
            maxItems: Int32? = nil
        ) {
            self.qualifier = qualifier
            self.durableExecutionName = durableExecutionName
            self.statuses = statuses
            self.startedAfter = startedAfter
            self.startedBefore = startedBefore
            self.reverseOrder = reverseOrder
            self.marker = marker
            self.maxItems = maxItems
        }
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutions.Request.ListDurableExecutionsByFunctionQuery.Statuses {
    public var description: String { rawValue }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutions.Request.ListDurableExecutionsByFunctionQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case running = "RUNNING"
        case succeeded = "SUCCEEDED"
        case failed = "FAILED"
        case timedOut = "TIMED_OUT"
        case stopped = "STOPPED"
        case deleting = "DELETING"
        case pausing = "PAUSING"
        case paused = "PAUSED"
    }
}
