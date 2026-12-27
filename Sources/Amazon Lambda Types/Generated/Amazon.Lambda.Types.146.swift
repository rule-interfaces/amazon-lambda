import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KafkaSchemaRegistryConfig: Hashable, Sendable, JSON.Coded {
        @Named("SchemaRegistryURI")
        public var schemaRegistryUri: String?
        @Named("EventRecordFormat")
        public var eventRecordFormat: Amazon.Lambda.KafkaSchemaRegistryConfig.EventRecordFormat?
        @Named("AccessConfigs")
        public var accessConfigs: [Amazon.Lambda.KafkaSchemaRegistryAccessConfig]?
        @Named("SchemaValidationConfigs")
        public var schemaValidationConfigs: [Amazon.Lambda.KafkaSchemaValidationConfig]?

        public init(
            schemaRegistryUri: String? = nil,
            eventRecordFormat: Amazon.Lambda.KafkaSchemaRegistryConfig.EventRecordFormat? = nil,
            accessConfigs: [Amazon.Lambda.KafkaSchemaRegistryAccessConfig]? = nil,
            schemaValidationConfigs: [Amazon.Lambda.KafkaSchemaValidationConfig]? = nil
        ) {
            self.schemaRegistryUri = schemaRegistryUri
            self.eventRecordFormat = eventRecordFormat
            self.accessConfigs = accessConfigs
            self.schemaValidationConfigs = schemaValidationConfigs
        }
    }
}

extension Amazon.Lambda.KafkaSchemaRegistryConfig.EventRecordFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JSON": .json
            case "SOURCE": .source
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "JSON"
        case .source: "SOURCE"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.KafkaSchemaRegistryConfig {
    public enum EventRecordFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case source
        case other(String)
    }
}
