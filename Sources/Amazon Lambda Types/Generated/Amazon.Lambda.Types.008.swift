import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLayerResponse: Hashable, Sendable, JSON.Coded {
        @Named("LayerName")
        public var layerName: String?
        @Named("LayerArn")
        public var layerArn: String?
        @Named("Description")
        public var description: String?
        @Named("State")
        public var state: Amazon.Lambda.CreateLayerResponse.State?
        @Named("LastModified")
        public var lastModified: String?
        @Named("StateReason")
        public var stateReason: String?
        @Named("StateReasonCode")
        public var stateReasonCode: String?
        @Named("LastUpdateStatus")
        public var lastUpdateStatus: Amazon.Lambda.CreateLayerResponse.LastUpdateStatus?
        @Named("LastUpdateStatusReason")
        public var lastUpdateStatusReason: String?
        @Named("LastUpdateStatusReasonCode")
        public var lastUpdateStatusReasonCode: String?

        public init(
            layerName: String? = nil,
            layerArn: String? = nil,
            description: String? = nil,
            state: Amazon.Lambda.CreateLayerResponse.State? = nil,
            lastModified: String? = nil,
            stateReason: String? = nil,
            stateReasonCode: String? = nil,
            lastUpdateStatus: Amazon.Lambda.CreateLayerResponse.LastUpdateStatus? = nil,
            lastUpdateStatusReason: String? = nil,
            lastUpdateStatusReasonCode: String? = nil
        ) {
            self.layerName = layerName
            self.layerArn = layerArn
            self.description = description
            self.state = state
            self.lastModified = lastModified
            self.stateReason = stateReason
            self.stateReasonCode = stateReasonCode
            self.lastUpdateStatus = lastUpdateStatus
            self.lastUpdateStatusReason = lastUpdateStatusReason
            self.lastUpdateStatusReasonCode = lastUpdateStatusReasonCode
        }
    }
}

extension Amazon.Lambda.CreateLayerResponse.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Deleting": .deleting
            case "Failed": .failed
            case "Pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .deleting: "Deleting"
        case .failed: "Failed"
        case .pending: "Pending"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.CreateLayerResponse.LastUpdateStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Successful": .successful
            case "Failed": .failed
            case "InProgress": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .successful: "Successful"
        case .failed: "Failed"
        case .inProgress: "InProgress"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.CreateLayerResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleting
        case failed
        case pending
        case other(String)
    }
}

extension Amazon.Lambda.CreateLayerResponse {
    public enum LastUpdateStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case successful
        case failed
        case inProgress
        case other(String)
    }
}
