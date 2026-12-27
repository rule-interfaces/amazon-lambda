import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityProviderLoggingConfig: Hashable, Sendable, JSON.Coded {
        @Named("SystemLogLevel")
        public var systemLogLevel: Amazon.Lambda.CapacityProviderLoggingConfig.SystemLogLevel?
        @Named("LogGroup")
        public var logGroup: String?

        public init(systemLogLevel: Amazon.Lambda.CapacityProviderLoggingConfig.SystemLogLevel? = nil, logGroup: String? = nil) {
            self.systemLogLevel = systemLogLevel
            self.logGroup = logGroup
        }
    }
}

extension Amazon.Lambda.CapacityProviderLoggingConfig.SystemLogLevel {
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

extension Amazon.Lambda.CapacityProviderLoggingConfig {
    public enum SystemLogLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debug
        case info
        case warn
        case other(String)
    }
}
