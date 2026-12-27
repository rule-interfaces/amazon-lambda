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
    public struct DurableExecutions: DurableExecutions.Interface, Sendable {
        public protocol Interface {
            var history: AmazonLambdaContracts.API.DurableExecutions.History { get }
            var state: AmazonLambdaContracts.API.DurableExecutions.State { get }
            func checkpointDurableExecution(
                durableExecutionArn: String,
                _ request: AmazonLambdaContracts.API.DurableExecutions.Request.CheckpointDurableExecution
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.CheckpointDurableExecutionResponse
            func getDurableExecution(
                durableExecutionArn: String,
                _ query: AmazonLambdaContracts.API.DurableExecutions.Request.GetDurableExecutionQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetDurableExecutionResponse
            func deleteDurableExecution(durableExecutionArn: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.DeleteDurableExecutionResponse
            func pauseDurableExecution(durableExecutionArn: String, _ request: AmazonLambdaContracts.API.DurableExecutions.Request.PauseDurableExecution) async throws(Amazon.Lambda.Failure)
            func resumeDurableExecution(durableExecutionArn: String, _ request: AmazonLambdaContracts.API.DurableExecutions.Request.ResumeDurableExecution) async throws(Amazon.Lambda.Failure)
            func stopDurableExecution(
                durableExecutionArn: String,
                _ request: AmazonLambdaContracts.API.DurableExecutions.Request.StopDurableExecution
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.StopDurableExecutionResponse
        }
    }
}

extension AmazonLambdaContracts.API.DurableExecutions: HTTP.Interface {}

extension AmazonLambdaContracts.API.DurableExecutions.CheckpointDurableExecution: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2025-12-01/durable-executions"
        \.durableExecutionArn
        "checkpoint"
        HTTP.Body.json(AmazonLambdaContracts.API.DurableExecutions.Request.CheckpointDurableExecution.self)
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.GetDurableExecution: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2025-12-01/durable-executions"
        \.durableExecutionArn
        HTTP.Query.form(AmazonLambdaContracts.API.DurableExecutions.Request.GetDurableExecutionQuery.self)
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.DeleteDurableExecution: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2025-12-01/durable-executions"
        \.durableExecutionArn
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.PauseDurableExecution: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2025-12-01/durable-executions"
        \.durableExecutionArn
        "pause"
        HTTP.Body.json(AmazonLambdaContracts.API.DurableExecutions.Request.PauseDurableExecution.self)
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.ResumeDurableExecution: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2025-12-01/durable-executions"
        \.durableExecutionArn
        "resume"
        HTTP.Body.json(AmazonLambdaContracts.API.DurableExecutions.Request.ResumeDurableExecution.self)
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.StopDurableExecution: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2025-12-01/durable-executions"
        \.durableExecutionArn
        "stop"
        HTTP.Body.json(AmazonLambdaContracts.API.DurableExecutions.Request.StopDurableExecution.self)
    }
}

extension AmazonLambdaContracts.API.DurableExecutions {
    public enum Request {}
}

extension AmazonLambdaContracts.API.DurableExecutions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckpointDurableExecution: Hashable, Sendable, JSON.Coded {
        @Named("CheckpointToken")
        public var checkpointToken: String
        @Named("Updates")
        public var updates: [Amazon.Lambda.OperationUpdate]?
        @Named("ClientToken")
        public var clientToken: String?

        public init(checkpointToken: String, updates: [Amazon.Lambda.OperationUpdate]? = nil, clientToken: String? = nil) {
            self.checkpointToken = checkpointToken
            self.updates = updates
            self.clientToken = clientToken
        }
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDurableExecutionQuery: Hashable, Sendable, Form.Coded {
        @Named("IncludeExecutionData")
        public var includeExecutionData: Bool?

        public init(includeExecutionData: Bool? = nil) {
            self.includeExecutionData = includeExecutionData
        }
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PauseDurableExecution: Hashable, Sendable, JSON.Coded {
        @Named("ClientToken")
        public var clientToken: String?
        @Named("Reason")
        public var reason: String?
        @Named("ExecutionTimeoutPaused")
        public var executionTimeoutPaused: Bool?

        public init(clientToken: String? = nil, reason: String? = nil, executionTimeoutPaused: Bool? = nil) {
            self.clientToken = clientToken
            self.reason = reason
            self.executionTimeoutPaused = executionTimeoutPaused
        }
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResumeDurableExecution: Hashable, Sendable, JSON.Coded {
        @Named("ClientToken")
        public var clientToken: String?
        @Named("Reason")
        public var reason: String?

        public init(clientToken: String? = nil, reason: String? = nil) {
            self.clientToken = clientToken
            self.reason = reason
        }
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopDurableExecution: Hashable, Sendable, JSON.Coded {
        @Named("ErrorMessage")
        public var errorMessage: String?
        @Named("ErrorType")
        public var errorType: String?
        @Named("ErrorData")
        public var errorData: String?
        @Named("StackTrace")
        public var stackTrace: [String]?

        public init(errorMessage: String? = nil, errorType: String? = nil, errorData: String? = nil, stackTrace: [String]? = nil) {
            self.errorMessage = errorMessage
            self.errorType = errorType
            self.errorData = errorData
            self.stackTrace = stackTrace
        }
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.Request.PauseDurableExecution: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientToken": clientToken as Any,
                "reason": reason.map { _ in "hidden" } as Any,
                "executionTimeoutPaused": executionTimeoutPaused as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.Request.ResumeDurableExecution: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientToken": clientToken as Any,
                "reason": reason.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonLambdaContracts.API.DurableExecutions.Request.StopDurableExecution: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "errorMessage": errorMessage.map { _ in "hidden" } as Any,
                "errorType": errorType.map { _ in "hidden" } as Any,
                "errorData": errorData.map { _ in "hidden" } as Any,
                "stackTrace": stackTrace.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
