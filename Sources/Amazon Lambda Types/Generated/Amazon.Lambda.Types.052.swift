import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutFunctionScalingConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("FunctionState")
        public var functionState: Amazon.Lambda.PutFunctionScalingConfigResponse.FunctionState?

        public init(functionState: Amazon.Lambda.PutFunctionScalingConfigResponse.FunctionState? = nil) {
            self.functionState = functionState
        }
    }
}

extension Amazon.Lambda.PutFunctionScalingConfigResponse.FunctionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Active": .active
            case "Inactive": .inactive
            case "Failed": .failed
            case "Deactivating": .deactivating
            case "Deactivated": .deactivated
            case "ActiveNonInvocable": .activeNonInvocable
            case "Deleting": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .active: "Active"
        case .inactive: "Inactive"
        case .failed: "Failed"
        case .deactivating: "Deactivating"
        case .deactivated: "Deactivated"
        case .activeNonInvocable: "ActiveNonInvocable"
        case .deleting: "Deleting"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.PutFunctionScalingConfigResponse {
    public enum FunctionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case inactive
        case failed
        case deactivating
        case deactivated
        case activeNonInvocable
        case deleting
        case other(String)
    }
}
