import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionVersionsByCapacityProviderListItem: Hashable, Sendable, JSON.Coded {
        @Named("FunctionArn")
        public var functionArn: String
        @Named("State")
        public var state: Amazon.Lambda.FunctionVersionsByCapacityProviderListItem.State

        public init(functionArn: String, state: Amazon.Lambda.FunctionVersionsByCapacityProviderListItem.State) {
            self.functionArn = functionArn
            self.state = state
        }
    }
}

extension Amazon.Lambda.FunctionVersionsByCapacityProviderListItem.State {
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

extension Amazon.Lambda.FunctionVersionsByCapacityProviderListItem {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
