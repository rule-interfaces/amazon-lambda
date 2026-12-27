import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisionedConcurrencyConfigListItem: Hashable, Sendable, JSON.Coded {
        @Named("FunctionArn")
        public var functionArn: String?
        @Named("RequestedProvisionedConcurrentExecutions")
        public var requestedProvisionedConcurrentExecutions: Int32?
        @Named("AvailableProvisionedConcurrentExecutions")
        public var availableProvisionedConcurrentExecutions: Int32?
        @Named("AllocatedProvisionedConcurrentExecutions")
        public var allocatedProvisionedConcurrentExecutions: Int32?
        @Named("Status")
        public var status: Amazon.Lambda.ProvisionedConcurrencyConfigListItem.Status?
        @Named("StatusReason")
        public var statusReason: String?
        @Named("LastModified")
        public var lastModified: String?

        public init(
            functionArn: String? = nil,
            requestedProvisionedConcurrentExecutions: Int32? = nil,
            availableProvisionedConcurrentExecutions: Int32? = nil,
            allocatedProvisionedConcurrentExecutions: Int32? = nil,
            status: Amazon.Lambda.ProvisionedConcurrencyConfigListItem.Status? = nil,
            statusReason: String? = nil,
            lastModified: String? = nil
        ) {
            self.functionArn = functionArn
            self.requestedProvisionedConcurrentExecutions = requestedProvisionedConcurrentExecutions
            self.availableProvisionedConcurrentExecutions = availableProvisionedConcurrentExecutions
            self.allocatedProvisionedConcurrentExecutions = allocatedProvisionedConcurrentExecutions
            self.status = status
            self.statusReason = statusReason
            self.lastModified = lastModified
        }
    }
}

extension Amazon.Lambda.ProvisionedConcurrencyConfigListItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "READY": .ready
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .ready: "READY"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.ProvisionedConcurrencyConfigListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case ready
        case failed
        case other(String)
    }
}
