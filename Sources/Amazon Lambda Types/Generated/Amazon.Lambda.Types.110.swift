import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopDurableExecutionsByFunctionDetails: Hashable, Sendable, JSON.Coded {
        @Named("Qualifier")
        public var qualifier: String?
        @Named("ExecutionStatuses")
        public var executionStatuses: [Amazon.Lambda.StopDurableExecutionsByFunctionDetails.ExecutionStatuses]?
        @Named("StartedBefore")
        public var startedBefore: Double?
        @Named("DryRun")
        public var dryRun: Bool?
        @Named("ApproximateExecutionsToStopCount")
        public var approximateExecutionsToStopCount: Int64?
        @Named("StoppedExecutionCount")
        public var stoppedExecutionCount: Int64?
        @Named("StopReason")
        public var stopReason: String?

        public init(
            qualifier: String? = nil,
            executionStatuses: [Amazon.Lambda.StopDurableExecutionsByFunctionDetails.ExecutionStatuses]? = nil,
            startedBefore: Double? = nil,
            dryRun: Bool? = nil,
            approximateExecutionsToStopCount: Int64? = nil,
            stoppedExecutionCount: Int64? = nil,
            stopReason: String? = nil
        ) {
            self.qualifier = qualifier
            self.executionStatuses = executionStatuses
            self.startedBefore = startedBefore
            self.dryRun = dryRun
            self.approximateExecutionsToStopCount = approximateExecutionsToStopCount
            self.stoppedExecutionCount = stoppedExecutionCount
            self.stopReason = stopReason
        }
    }
}

extension Amazon.Lambda.StopDurableExecutionsByFunctionDetails.ExecutionStatuses {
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

extension Amazon.Lambda.StopDurableExecutionsByFunctionDetails {
    public enum ExecutionStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case paused
        case other(String)
    }
}
