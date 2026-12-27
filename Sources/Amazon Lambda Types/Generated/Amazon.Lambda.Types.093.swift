import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventSourceMappingLoggingConfig: Hashable, Sendable, JSON.Coded {
        @Named("SystemLogLevel")
        public var systemLogLevel: Amazon.Lambda.EventSourceMappingLoggingConfig.SystemLogLevel?

        public init(systemLogLevel: Amazon.Lambda.EventSourceMappingLoggingConfig.SystemLogLevel? = nil) {
            self.systemLogLevel = systemLogLevel
        }
    }
}

extension Amazon.Lambda.EventSourceMappingLoggingConfig.SystemLogLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEBUG": .debug
            case "INFO": .info
            case "WARN": .warn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .debug: "DEBUG"
        case .info: "INFO"
        case .warn: "WARN"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.EventSourceMappingLoggingConfig {
    public enum SystemLogLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debug
        case info
        case warn
        case other(String)
    }
}
