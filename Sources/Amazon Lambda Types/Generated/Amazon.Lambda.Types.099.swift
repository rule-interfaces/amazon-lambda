import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentDBEventSourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("DatabaseName")
        public var databaseName: String?
        @Named("CollectionName")
        public var collectionName: String?
        @Named("FullDocument")
        public var fullDocument: Amazon.Lambda.DocumentDBEventSourceConfig.FullDocument?

        public init(databaseName: String? = nil, collectionName: String? = nil, fullDocument: Amazon.Lambda.DocumentDBEventSourceConfig.FullDocument? = nil) {
            self.databaseName = databaseName
            self.collectionName = collectionName
            self.fullDocument = fullDocument
        }
    }
}

extension Amazon.Lambda.DocumentDBEventSourceConfig.FullDocument {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UpdateLookup": .updateLookup
            case "Default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .updateLookup: "UpdateLookup"
        case .`default`: "Default"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.DocumentDBEventSourceConfig {
    public enum FullDocument: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case updateLookup
        case `default`
        case other(String)
    }
}
