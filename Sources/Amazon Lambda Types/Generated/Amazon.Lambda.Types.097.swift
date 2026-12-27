import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonManagedKafkaEventSourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("ConsumerGroupId")
        public var consumerGroupId: String?
        @Named("SchemaRegistryConfig")
        public var schemaRegistryConfig: Amazon.Lambda.KafkaSchemaRegistryConfig?

        public init(consumerGroupId: String? = nil, schemaRegistryConfig: Amazon.Lambda.KafkaSchemaRegistryConfig? = nil) {
            self.consumerGroupId = consumerGroupId
            self.schemaRegistryConfig = schemaRegistryConfig
        }
    }
}
