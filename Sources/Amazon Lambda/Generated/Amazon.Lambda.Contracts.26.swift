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
    public struct State: State.Interface, Sendable {
        public protocol Interface {
            func getDurableExecutionState(
                durableExecutionArn: String,
                _ query: AmazonLambdaContracts.API.DurableExecutions.State.Request.GetDurableExecutionStateQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetDurableExecutionStateResponse
        }
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.State: HTTP.Interface {}

extension AmazonLambdaContracts.API.DurableExecutions.State.GetDurableExecutionState: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2025-12-01/durable-executions"
        \.durableExecutionArn
        "state"
        HTTP.Query.form(AmazonLambdaContracts.API.DurableExecutions.State.Request.GetDurableExecutionStateQuery.self)
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.State {
    public enum Request {}
}

extension AmazonLambdaContracts.API.DurableExecutions.State.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDurableExecutionStateQuery: Hashable, Sendable, Form.Coded {
        @Named("CheckpointToken")
        public var checkpointToken: String
        @Named("Marker")
        public var marker: String?
        @Named("MaxItems")
        public var maxItems: Int32?

        public init(checkpointToken: String, marker: String? = nil, maxItems: Int32? = nil) {
            self.checkpointToken = checkpointToken
            self.marker = marker
            self.maxItems = maxItems
        }
    }
}
