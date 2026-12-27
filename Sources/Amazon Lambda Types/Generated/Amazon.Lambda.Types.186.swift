import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KafkaSchemaValidationConfig: Hashable, Sendable, JSON.Coded {
        @Named("Attribute")
        public var attribute: Amazon.Lambda.KafkaSchemaValidationConfig.Attribute?

        public init(attribute: Amazon.Lambda.KafkaSchemaValidationConfig.Attribute? = nil) {
            self.attribute = attribute
        }
    }
}

extension Amazon.Lambda.KafkaSchemaValidationConfig.Attribute {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEY": .key
            case "VALUE": .value
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .key: "KEY"
        case .value: "VALUE"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.KafkaSchemaValidationConfig {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case key
        case value
        case other(String)
    }
}
