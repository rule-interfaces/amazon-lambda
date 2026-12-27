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

extension AmazonLambdaContracts.API.Functions.DurableExecutions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stop: Stop.Interface, Sendable {
        public protocol Interface {
            func stopDurableExecutionsByFunction(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunctionQuery,
                _ request: AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunction
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.StopDurableExecutionsByFunctionResponse
        }
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutions.Stop: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.StopDurableExecutionsByFunction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2025-12-01/functions"
        \.functionName
        "durable-executions/stop"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunctionQuery.self)
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunction.self)
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutions.Stop {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopDurableExecutionsByFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopDurableExecutionsByFunction: Hashable, Sendable, JSON.Coded {
        @Named("ExecutionStatuses")
        public var executionStatuses: [AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunction.ExecutionStatuses]
        @Named("StartedBefore")
        public var startedBefore: Double?
        @Named("StopReason")
        public var stopReason: String?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(
            executionStatuses: [AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunction.ExecutionStatuses],
            startedBefore: Double? = nil,
            stopReason: String? = nil,
            dryRun: Bool? = nil
        ) {
            self.executionStatuses = executionStatuses
            self.startedBefore = startedBefore
            self.stopReason = stopReason
            self.dryRun = dryRun
        }
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunction.ExecutionStatuses {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUNNING": .running
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "RUNNING"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunction {
    public enum ExecutionStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case paused
        case other(String)
    }
}
