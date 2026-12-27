import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationUpdate: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("Type")
        public var type: Amazon.Lambda.OperationUpdate.TypeValue
        @Named("Action")
        public var action: Amazon.Lambda.OperationUpdate.Action
        @Named("ParentId")
        public var parentId: String?
        @Named("Name")
        public var name: String?
        @Named("SubType")
        public var subType: String?
        @Named("Payload")
        public var payload: String?
        @Named("Error")
        public var error: Amazon.Lambda.ErrorObject?
        @Named("ContextOptions")
        public var contextOptions: Amazon.Lambda.ContextOptions?
        @Named("StepOptions")
        public var stepOptions: Amazon.Lambda.StepOptions?
        @Named("WaitOptions")
        public var waitOptions: Amazon.Lambda.WaitOptions?
        @Named("CallbackOptions")
        public var callbackOptions: Amazon.Lambda.CallbackOptions?
        @Named("ChainedInvokeOptions")
        public var chainedInvokeOptions: Amazon.Lambda.ChainedInvokeOptions?

        public init(
            id: String,
            type: Amazon.Lambda.OperationUpdate.TypeValue,
            action: Amazon.Lambda.OperationUpdate.Action,
            parentId: String? = nil,
            name: String? = nil,
            subType: String? = nil,
            payload: String? = nil,
            error: Amazon.Lambda.ErrorObject? = nil,
            contextOptions: Amazon.Lambda.ContextOptions? = nil,
            stepOptions: Amazon.Lambda.StepOptions? = nil,
            waitOptions: Amazon.Lambda.WaitOptions? = nil,
            callbackOptions: Amazon.Lambda.CallbackOptions? = nil,
            chainedInvokeOptions: Amazon.Lambda.ChainedInvokeOptions? = nil
        ) {
            self.id = id
            self.type = type
            self.action = action
            self.parentId = parentId
            self.name = name
            self.subType = subType
            self.payload = payload
            self.error = error
            self.contextOptions = contextOptions
            self.stepOptions = stepOptions
            self.waitOptions = waitOptions
            self.callbackOptions = callbackOptions
            self.chainedInvokeOptions = chainedInvokeOptions
        }
    }
}

extension Amazon.Lambda.OperationUpdate.TypeValue {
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

extension Amazon.Lambda.OperationUpdate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "START": .start
            case "SUCCEED": .succeed
            case "FAIL": .fail
            case "RETRY": .retry
            case "CANCEL": .cancel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .start: "START"
        case .succeed: "SUCCEED"
        case .fail: "FAIL"
        case .retry: "RETRY"
        case .cancel: "CANCEL"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.OperationUpdate {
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

extension Amazon.Lambda.OperationUpdate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case start
        case succeed
        case fail
        case retry
        case cancel
        case other(String)
    }
}

extension Amazon.Lambda.OperationUpdate: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "type": type as Any,
                "action": action as Any,
                "parentId": parentId as Any,
                "name": name as Any,
                "subType": subType as Any,
                "payload": payload.map { _ in "hidden" } as Any,
                "error": error as Any,
                "contextOptions": contextOptions as Any,
                "stepOptions": stepOptions as Any,
                "waitOptions": waitOptions as Any,
                "callbackOptions": callbackOptions as Any,
                "chainedInvokeOptions": chainedInvokeOptions as Any,
            ],
            displayStyle: .struct
        )
    }
}
