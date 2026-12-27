import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutProvisionedConcurrencyConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("RequestedProvisionedConcurrentExecutions")
        public var requestedProvisionedConcurrentExecutions: Int32?
        @Named("AllocatedProvisionedConcurrentExecutions")
        public var allocatedProvisionedConcurrentExecutions: Int32?
        @Named("AvailableProvisionedConcurrentExecutions")
        public var availableProvisionedConcurrentExecutions: Int32?
        @Named("Status")
        public var status: Amazon.Lambda.PutProvisionedConcurrencyConfigResponse.Status?
        @Named("StatusReason")
        public var statusReason: String?
        @Named("LastModified")
        public var lastModified: String?

        public init(
            requestedProvisionedConcurrentExecutions: Int32? = nil,
            allocatedProvisionedConcurrentExecutions: Int32? = nil,
            availableProvisionedConcurrentExecutions: Int32? = nil,
            status: Amazon.Lambda.PutProvisionedConcurrencyConfigResponse.Status? = nil,
            statusReason: String? = nil,
            lastModified: String? = nil
        ) {
            self.requestedProvisionedConcurrentExecutions = requestedProvisionedConcurrentExecutions
            self.allocatedProvisionedConcurrentExecutions = allocatedProvisionedConcurrentExecutions
            self.availableProvisionedConcurrentExecutions = availableProvisionedConcurrentExecutions
            self.status = status
            self.statusReason = statusReason
            self.lastModified = lastModified
        }
    }
}

extension Amazon.Lambda.PutProvisionedConcurrencyConfigResponse.Status {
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

extension Amazon.Lambda.PutProvisionedConcurrencyConfigResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case ready
        case failed
        case other(String)
    }
}
