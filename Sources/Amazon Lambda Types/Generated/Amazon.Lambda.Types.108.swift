import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LayersListItem: Hashable, Sendable, JSON.Coded {
        @Named("LayerName")
        public var layerName: String?
        @Named("LayerArn")
        public var layerArn: String?
        @Named("Description")
        public var description: String?
        @Named("State")
        public var state: Amazon.Lambda.LayersListItem.State?
        @Named("LatestMatchingVersion")
        public var latestMatchingVersion: Amazon.Lambda.LayerVersionsListItem?

        public init(
            layerName: String? = nil,
            layerArn: String? = nil,
            description: String? = nil,
            state: Amazon.Lambda.LayersListItem.State? = nil,
            latestMatchingVersion: Amazon.Lambda.LayerVersionsListItem? = nil
        ) {
            self.layerName = layerName
            self.layerArn = layerArn
            self.description = description
            self.state = state
            self.latestMatchingVersion = latestMatchingVersion
        }
    }
}

extension Amazon.Lambda.LayersListItem.State {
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

extension Amazon.Lambda.LayersListItem {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleting
        case failed
        case pending
        case other(String)
    }
}
