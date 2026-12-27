import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Execution: Hashable, Sendable, JSON.Coded {
        @Named("DurableExecutionArn")
        public var durableExecutionArn: String
        @Named("DurableExecutionName")
        public var durableExecutionName: String
        @Named("FunctionArn")
        public var functionArn: String
        @Named("Status")
        public var status: Amazon.Lambda.Execution.Status
        @Named("StartTimestamp")
        public var startTimestamp: Double
        @Named("EndTimestamp")
        public var endTimestamp: Double?
        @Named("KMSKeyArn")
        public var kmsKeyArn: String?

        public init(
            durableExecutionArn: String,
            durableExecutionName: String,
            functionArn: String,
            status: Amazon.Lambda.Execution.Status,
            startTimestamp: Double,
            endTimestamp: Double? = nil,
            kmsKeyArn: String? = nil
        ) {
            self.durableExecutionArn = durableExecutionArn
            self.durableExecutionName = durableExecutionName
            self.functionArn = functionArn
            self.status = status
            self.startTimestamp = startTimestamp
            self.endTimestamp = endTimestamp
            self.kmsKeyArn = kmsKeyArn
        }
    }
}

extension Amazon.Lambda.Execution.Status {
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

extension Amazon.Lambda.Execution {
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
