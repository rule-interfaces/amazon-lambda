import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDurableExecutionResponse: Hashable, Sendable, JSON.Coded {
        @Named("DurableExecutionArn")
        public var durableExecutionArn: String
        @Named("DurableExecutionName")
        public var durableExecutionName: String
        @Named("FunctionArn")
        public var functionArn: String
        @Named("StartTimestamp")
        public var startTimestamp: Double
        @Named("Status")
        public var status: Amazon.Lambda.GetDurableExecutionResponse.Status
        @Named("InputPayload")
        public var inputPayload: String?
        @Named("Result")
        public var result: String?
        @Named("Error")
        public var error: Amazon.Lambda.ErrorObject?
        @Named("EndTimestamp")
        public var endTimestamp: Double?
        @Named("Version")
        public var version: String?
        @Named("TraceHeader")
        public var traceHeader: Amazon.Lambda.TraceHeader?
        @Named("ExecutionDataIncluded")
        public var executionDataIncluded: Bool?
        @Named("DurableConfig")
        public var durableConfig: Amazon.Lambda.DurableConfig?
        @Named("PauseDetails")
        public var pauseDetails: Amazon.Lambda.PauseDetails?
        @Named("ExpectedExecutionTimeoutTimestamp")
        public var expectedExecutionTimeoutTimestamp: Double?

        public init(
            durableExecutionArn: String,
            durableExecutionName: String,
            functionArn: String,
            startTimestamp: Double,
            status: Amazon.Lambda.GetDurableExecutionResponse.Status,
            inputPayload: String? = nil,
            result: String? = nil,
            error: Amazon.Lambda.ErrorObject? = nil,
            endTimestamp: Double? = nil,
            version: String? = nil,
            traceHeader: Amazon.Lambda.TraceHeader? = nil,
            executionDataIncluded: Bool? = nil,
            durableConfig: Amazon.Lambda.DurableConfig? = nil,
            pauseDetails: Amazon.Lambda.PauseDetails? = nil,
            expectedExecutionTimeoutTimestamp: Double? = nil
        ) {
            self.durableExecutionArn = durableExecutionArn
            self.durableExecutionName = durableExecutionName
            self.functionArn = functionArn
            self.startTimestamp = startTimestamp
            self.status = status
            self.inputPayload = inputPayload
            self.result = result
            self.error = error
            self.endTimestamp = endTimestamp
            self.version = version
            self.traceHeader = traceHeader
            self.executionDataIncluded = executionDataIncluded
            self.durableConfig = durableConfig
            self.pauseDetails = pauseDetails
            self.expectedExecutionTimeoutTimestamp = expectedExecutionTimeoutTimestamp
        }
    }
}

extension Amazon.Lambda.GetDurableExecutionResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUNNING": .running
            case "SUCCEEDED": .succeeded
            case "FAILED": .failed
            case "TIMED_OUT": .timedOut
            case "STOPPED": .stopped
            case "DELETING": .deleting
            case "PAUSING": .pausing
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "RUNNING"
        case .succeeded: "SUCCEEDED"
        case .failed: "FAILED"
        case .timedOut: "TIMED_OUT"
        case .stopped: "STOPPED"
        case .deleting: "DELETING"
        case .pausing: "PAUSING"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.GetDurableExecutionResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case succeeded
        case failed
        case timedOut
        case stopped
        case deleting
        case pausing
        case paused
        case other(String)
    }
}

extension Amazon.Lambda.GetDurableExecutionResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "durableExecutionArn": durableExecutionArn as Any,
                "durableExecutionName": durableExecutionName as Any,
                "functionArn": functionArn as Any,
                "startTimestamp": startTimestamp as Any,
                "status": status as Any,
                "inputPayload": inputPayload.map { _ in "hidden" } as Any,
                "result": result.map { _ in "hidden" } as Any,
                "error": error as Any,
                "endTimestamp": endTimestamp as Any,
                "version": version as Any,
                "traceHeader": traceHeader as Any,
                "executionDataIncluded": executionDataIncluded as Any,
                "durableConfig": durableConfig as Any,
                "pauseDetails": pauseDetails as Any,
                "expectedExecutionTimeoutTimestamp": expectedExecutionTimeoutTimestamp as Any,
            ],
            displayStyle: .struct
        )
    }
}
