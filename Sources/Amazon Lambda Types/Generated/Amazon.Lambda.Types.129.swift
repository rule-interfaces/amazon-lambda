import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        @Named("EventType")
        public var eventType: Amazon.Lambda.Event.EventType?
        @Named("SubType")
        public var subType: String?
        @Named("EventId")
        public var eventId: Int32?
        @Named("Id")
        public var id: String?
        @Named("Name")
        public var name: String?
        @Named("EventTimestamp")
        public var eventTimestamp: Double?
        @Named("ParentId")
        public var parentId: String?
        @Named("ExecutionStartedDetails")
        public var executionStartedDetails: Amazon.Lambda.ExecutionStartedDetails?
        @Named("ExecutionSucceededDetails")
        public var executionSucceededDetails: Amazon.Lambda.ExecutionSucceededDetails?
        @Named("ExecutionFailedDetails")
        public var executionFailedDetails: Amazon.Lambda.ExecutionFailedDetails?
        @Named("ExecutionTimedOutDetails")
        public var executionTimedOutDetails: Amazon.Lambda.ExecutionTimedOutDetails?
        @Named("ExecutionStoppedDetails")
        public var executionStoppedDetails: Amazon.Lambda.ExecutionStoppedDetails?
        @Named("ContextStartedDetails")
        public var contextStartedDetails: JSON?
        @Named("ContextSucceededDetails")
        public var contextSucceededDetails: Amazon.Lambda.ContextSucceededDetails?
        @Named("ContextFailedDetails")
        public var contextFailedDetails: Amazon.Lambda.ContextFailedDetails?
        @Named("WaitStartedDetails")
        public var waitStartedDetails: Amazon.Lambda.WaitStartedDetails?
        @Named("WaitSucceededDetails")
        public var waitSucceededDetails: Amazon.Lambda.WaitSucceededDetails?
        @Named("WaitCancelledDetails")
        public var waitCancelledDetails: Amazon.Lambda.WaitCancelledDetails?
        @Named("StepStartedDetails")
        public var stepStartedDetails: JSON?
        @Named("StepSucceededDetails")
        public var stepSucceededDetails: Amazon.Lambda.StepSucceededDetails?
        @Named("StepFailedDetails")
        public var stepFailedDetails: Amazon.Lambda.StepFailedDetails?
        @Named("ChainedInvokeStartedDetails")
        public var chainedInvokeStartedDetails: Amazon.Lambda.ChainedInvokeStartedDetails?
        @Named("ChainedInvokeSucceededDetails")
        public var chainedInvokeSucceededDetails: Amazon.Lambda.ChainedInvokeSucceededDetails?
        @Named("ChainedInvokeFailedDetails")
        public var chainedInvokeFailedDetails: Amazon.Lambda.ChainedInvokeFailedDetails?
        @Named("ChainedInvokeTimedOutDetails")
        public var chainedInvokeTimedOutDetails: Amazon.Lambda.ChainedInvokeTimedOutDetails?
        @Named("ChainedInvokeStoppedDetails")
        public var chainedInvokeStoppedDetails: Amazon.Lambda.ChainedInvokeStoppedDetails?
        @Named("CallbackStartedDetails")
        public var callbackStartedDetails: Amazon.Lambda.CallbackStartedDetails?
        @Named("CallbackSucceededDetails")
        public var callbackSucceededDetails: Amazon.Lambda.CallbackSucceededDetails?
        @Named("CallbackFailedDetails")
        public var callbackFailedDetails: Amazon.Lambda.CallbackFailedDetails?
        @Named("CallbackTimedOutDetails")
        public var callbackTimedOutDetails: Amazon.Lambda.CallbackTimedOutDetails?
        @Named("InvocationCompletedDetails")
        public var invocationCompletedDetails: Amazon.Lambda.InvocationCompletedDetails?
        @Named("ExecutionPausedDetails")
        public var executionPausedDetails: Amazon.Lambda.ExecutionPausedDetails?
        @Named("ExecutionResumedDetails")
        public var executionResumedDetails: Amazon.Lambda.ExecutionResumedDetails?

        @inline(never)
        public init(
            eventType: Amazon.Lambda.Event.EventType? = nil,
            subType: String? = nil,
            eventId: Int32? = nil,
            id: String? = nil,
            name: String? = nil,
            eventTimestamp: Double? = nil,
            parentId: String? = nil,
            executionStartedDetails: Amazon.Lambda.ExecutionStartedDetails? = nil,
            executionSucceededDetails: Amazon.Lambda.ExecutionSucceededDetails? = nil,
            executionFailedDetails: Amazon.Lambda.ExecutionFailedDetails? = nil,
            executionTimedOutDetails: Amazon.Lambda.ExecutionTimedOutDetails? = nil,
            executionStoppedDetails: Amazon.Lambda.ExecutionStoppedDetails? = nil,
            contextStartedDetails: JSON? = nil,
            contextSucceededDetails: Amazon.Lambda.ContextSucceededDetails? = nil,
            contextFailedDetails: Amazon.Lambda.ContextFailedDetails? = nil,
            waitStartedDetails: Amazon.Lambda.WaitStartedDetails? = nil,
            waitSucceededDetails: Amazon.Lambda.WaitSucceededDetails? = nil,
            waitCancelledDetails: Amazon.Lambda.WaitCancelledDetails? = nil,
            stepStartedDetails: JSON? = nil,
            stepSucceededDetails: Amazon.Lambda.StepSucceededDetails? = nil,
            stepFailedDetails: Amazon.Lambda.StepFailedDetails? = nil,
            chainedInvokeStartedDetails: Amazon.Lambda.ChainedInvokeStartedDetails? = nil,
            chainedInvokeSucceededDetails: Amazon.Lambda.ChainedInvokeSucceededDetails? = nil,
            chainedInvokeFailedDetails: Amazon.Lambda.ChainedInvokeFailedDetails? = nil,
            chainedInvokeTimedOutDetails: Amazon.Lambda.ChainedInvokeTimedOutDetails? = nil,
            chainedInvokeStoppedDetails: Amazon.Lambda.ChainedInvokeStoppedDetails? = nil,
            callbackStartedDetails: Amazon.Lambda.CallbackStartedDetails? = nil,
            callbackSucceededDetails: Amazon.Lambda.CallbackSucceededDetails? = nil,
            callbackFailedDetails: Amazon.Lambda.CallbackFailedDetails? = nil,
            callbackTimedOutDetails: Amazon.Lambda.CallbackTimedOutDetails? = nil,
            invocationCompletedDetails: Amazon.Lambda.InvocationCompletedDetails? = nil,
            executionPausedDetails: Amazon.Lambda.ExecutionPausedDetails? = nil,
            executionResumedDetails: Amazon.Lambda.ExecutionResumedDetails? = nil
        ) {
            self.eventType = eventType
            self.subType = subType
            self.eventId = eventId
            self.id = id
            self.name = name
            self.eventTimestamp = eventTimestamp
            self.parentId = parentId
            self.executionStartedDetails = executionStartedDetails
            self.executionSucceededDetails = executionSucceededDetails
            self.executionFailedDetails = executionFailedDetails
            self.executionTimedOutDetails = executionTimedOutDetails
            self.executionStoppedDetails = executionStoppedDetails
            self.contextStartedDetails = contextStartedDetails
            self.contextSucceededDetails = contextSucceededDetails
            self.contextFailedDetails = contextFailedDetails
            self.waitStartedDetails = waitStartedDetails
            self.waitSucceededDetails = waitSucceededDetails
            self.waitCancelledDetails = waitCancelledDetails
            self.stepStartedDetails = stepStartedDetails
            self.stepSucceededDetails = stepSucceededDetails
            self.stepFailedDetails = stepFailedDetails
            self.chainedInvokeStartedDetails = chainedInvokeStartedDetails
            self.chainedInvokeSucceededDetails = chainedInvokeSucceededDetails
            self.chainedInvokeFailedDetails = chainedInvokeFailedDetails
            self.chainedInvokeTimedOutDetails = chainedInvokeTimedOutDetails
            self.chainedInvokeStoppedDetails = chainedInvokeStoppedDetails
            self.callbackStartedDetails = callbackStartedDetails
            self.callbackSucceededDetails = callbackSucceededDetails
            self.callbackFailedDetails = callbackFailedDetails
            self.callbackTimedOutDetails = callbackTimedOutDetails
            self.invocationCompletedDetails = invocationCompletedDetails
            self.executionPausedDetails = executionPausedDetails
            self.executionResumedDetails = executionResumedDetails
        }
    }
}

extension Amazon.Lambda.Event.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ExecutionStarted": .executionStarted
            case "ExecutionSucceeded": .executionSucceeded
            case "ExecutionFailed": .executionFailed
            case "ExecutionTimedOut": .executionTimedOut
            case "ExecutionStopped": .executionStopped
            case "ContextStarted": .contextStarted
            case "ContextSucceeded": .contextSucceeded
            case "ContextFailed": .contextFailed
            case "WaitStarted": .waitStarted
            case "WaitSucceeded": .waitSucceeded
            case "WaitCancelled": .waitCancelled
            case "StepStarted": .stepStarted
            case "StepSucceeded": .stepSucceeded
            case "StepFailed": .stepFailed
            case "ChainedInvokeStarted": .chainedInvokeStarted
            case "ChainedInvokeSucceeded": .chainedInvokeSucceeded
            case "ChainedInvokeFailed": .chainedInvokeFailed
            case "ChainedInvokeTimedOut": .chainedInvokeTimedOut
            case "ChainedInvokeStopped": .chainedInvokeStopped
            case "CallbackStarted": .callbackStarted
            case "CallbackSucceeded": .callbackSucceeded
            case "CallbackFailed": .callbackFailed
            case "CallbackTimedOut": .callbackTimedOut
            case "InvocationCompleted": .invocationCompleted
            case "ExecutionPaused": .executionPaused
            case "ExecutionResumed": .executionResumed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .executionStarted: "ExecutionStarted"
        case .executionSucceeded: "ExecutionSucceeded"
        case .executionFailed: "ExecutionFailed"
        case .executionTimedOut: "ExecutionTimedOut"
        case .executionStopped: "ExecutionStopped"
        case .contextStarted: "ContextStarted"
        case .contextSucceeded: "ContextSucceeded"
        case .contextFailed: "ContextFailed"
        case .waitStarted: "WaitStarted"
        case .waitSucceeded: "WaitSucceeded"
        case .waitCancelled: "WaitCancelled"
        case .stepStarted: "StepStarted"
        case .stepSucceeded: "StepSucceeded"
        case .stepFailed: "StepFailed"
        case .chainedInvokeStarted: "ChainedInvokeStarted"
        case .chainedInvokeSucceeded: "ChainedInvokeSucceeded"
        case .chainedInvokeFailed: "ChainedInvokeFailed"
        case .chainedInvokeTimedOut: "ChainedInvokeTimedOut"
        case .chainedInvokeStopped: "ChainedInvokeStopped"
        case .callbackStarted: "CallbackStarted"
        case .callbackSucceeded: "CallbackSucceeded"
        case .callbackFailed: "CallbackFailed"
        case .callbackTimedOut: "CallbackTimedOut"
        case .invocationCompleted: "InvocationCompleted"
        case .executionPaused: "ExecutionPaused"
        case .executionResumed: "ExecutionResumed"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.Event {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case executionStarted
        case executionSucceeded
        case executionFailed
        case executionTimedOut
        case executionStopped
        case contextStarted
        case contextSucceeded
        case contextFailed
        case waitStarted
        case waitSucceeded
        case waitCancelled
        case stepStarted
        case stepSucceeded
        case stepFailed
        case chainedInvokeStarted
        case chainedInvokeSucceeded
        case chainedInvokeFailed
        case chainedInvokeTimedOut
        case chainedInvokeStopped
        case callbackStarted
        case callbackSucceeded
        case callbackFailed
        case callbackTimedOut
        case invocationCompleted
        case executionPaused
        case executionResumed
        case other(String)
    }
}
