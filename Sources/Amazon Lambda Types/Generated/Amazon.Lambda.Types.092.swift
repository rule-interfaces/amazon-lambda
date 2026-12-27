import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventSourceMappingMetricsConfig: Hashable, Sendable, JSON.Coded {
        @Named("Metrics")
        public var metrics: [Amazon.Lambda.EventSourceMappingMetricsConfig.Metrics]?

        public init(metrics: [Amazon.Lambda.EventSourceMappingMetricsConfig.Metrics]? = nil) {
            self.metrics = metrics
        }
    }
}

extension Amazon.Lambda.EventSourceMappingMetricsConfig.Metrics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EventCount": .eventCount
            case "ErrorCount": .errorCount
            case "KafkaMetrics": .kafkaMetrics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eventCount: "EventCount"
        case .errorCount: "ErrorCount"
        case .kafkaMetrics: "KafkaMetrics"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.EventSourceMappingMetricsConfig {
    public enum Metrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eventCount
        case errorCount
        case kafkaMetrics
        case other(String)
    }
}
