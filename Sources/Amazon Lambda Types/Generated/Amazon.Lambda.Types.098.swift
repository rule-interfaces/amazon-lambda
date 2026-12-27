import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfManagedKafkaEventSourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("ConsumerGroupId")
        public var consumerGroupId: String?
        @Named("SchemaRegistryConfig")
        public var schemaRegistryConfig: Amazon.Lambda.KafkaSchemaRegistryConfig?
        @Named("ConsumptionMode")
        public var consumptionMode: Amazon.Lambda.SelfManagedKafkaEventSourceConfig.ConsumptionMode?

        public init(
            consumerGroupId: String? = nil,
            schemaRegistryConfig: Amazon.Lambda.KafkaSchemaRegistryConfig? = nil,
            consumptionMode: Amazon.Lambda.SelfManagedKafkaEventSourceConfig.ConsumptionMode? = nil
        ) {
            self.consumerGroupId = consumerGroupId
            self.schemaRegistryConfig = schemaRegistryConfig
            self.consumptionMode = consumptionMode
        }
    }
}

extension Amazon.Lambda.SelfManagedKafkaEventSourceConfig.ConsumptionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Stream": .stream
            case "Queue": .queue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stream: "Stream"
        case .queue: "Queue"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.SelfManagedKafkaEventSourceConfig {
    public enum ConsumptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stream
        case queue
        case other(String)
    }
}
