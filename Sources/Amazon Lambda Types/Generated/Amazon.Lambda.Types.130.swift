import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operation: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("Type")
        public var type: Amazon.Lambda.Operation.TypeValue
        @Named("StartTimestamp")
        public var startTimestamp: Double
        @Named("Status")
        public var status: Amazon.Lambda.Operation.Status
        @Named("ParentId")
        public var parentId: String?
        @Named("Name")
        public var name: String?
        @Named("SubType")
        public var subType: String?
        @Named("EndTimestamp")
        public var endTimestamp: Double?
        @Named("ExecutionDetails")
        public var executionDetails: Amazon.Lambda.ExecutionDetails?
        @Named("ContextDetails")
        public var contextDetails: Amazon.Lambda.ContextDetails?
        @Named("StepDetails")
        public var stepDetails: Amazon.Lambda.StepDetails?
        @Named("WaitDetails")
        public var waitDetails: Amazon.Lambda.WaitDetails?
        @Named("CallbackDetails")
        public var callbackDetails: Amazon.Lambda.CallbackDetails?
        @Named("ChainedInvokeDetails")
        public var chainedInvokeDetails: Amazon.Lambda.ChainedInvokeDetails?

        public init(
            id: String,
            type: Amazon.Lambda.Operation.TypeValue,
            startTimestamp: Double,
            status: Amazon.Lambda.Operation.Status,
            parentId: String? = nil,
            name: String? = nil,
            subType: String? = nil,
            endTimestamp: Double? = nil,
            executionDetails: Amazon.Lambda.ExecutionDetails? = nil,
            contextDetails: Amazon.Lambda.ContextDetails? = nil,
            stepDetails: Amazon.Lambda.StepDetails? = nil,
            waitDetails: Amazon.Lambda.WaitDetails? = nil,
            callbackDetails: Amazon.Lambda.CallbackDetails? = nil,
            chainedInvokeDetails: Amazon.Lambda.ChainedInvokeDetails? = nil
        ) {
            self.id = id
            self.type = type
            self.startTimestamp = startTimestamp
            self.status = status
            self.parentId = parentId
            self.name = name
            self.subType = subType
            self.endTimestamp = endTimestamp
            self.executionDetails = executionDetails
            self.contextDetails = contextDetails
            self.stepDetails = stepDetails
            self.waitDetails = waitDetails
            self.callbackDetails = callbackDetails
            self.chainedInvokeDetails = chainedInvokeDetails
        }
    }
}

extension Amazon.Lambda.Operation.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXECUTION": .execution
            case "CONTEXT": .context
            case "STEP": .step
            case "WAIT": .wait
            case "CALLBACK": .callback
            case "CHAINED_INVOKE": .chainedInvoke
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .execution: "EXECUTION"
        case .context: "CONTEXT"
        case .step: "STEP"
        case .wait: "WAIT"
        case .callback: "CALLBACK"
        case .chainedInvoke: "CHAINED_INVOKE"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.Operation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STARTED": .started
            case "PENDING": .pending
            case "READY": .ready
            case "SUCCEEDED": .succeeded
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            case "TIMED_OUT": .timedOut
            case "STOPPED": .stopped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "STARTED"
        case .pending: "PENDING"
        case .ready: "READY"
        case .succeeded: "SUCCEEDED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .timedOut: "TIMED_OUT"
        case .stopped: "STOPPED"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.Operation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case execution
        case context
        case step
        case wait
        case callback
        case chainedInvoke
        case other(String)
    }
}

extension Amazon.Lambda.Operation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case pending
        case ready
        case succeeded
        case failed
        case cancelled
        case timedOut
        case stopped
        case other(String)
    }
}
