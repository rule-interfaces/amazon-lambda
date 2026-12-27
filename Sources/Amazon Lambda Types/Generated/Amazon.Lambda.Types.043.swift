import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoggingConfig: Hashable, Sendable, JSON.Coded {
        @Named("LogFormat")
        public var logFormat: Amazon.Lambda.LoggingConfig.LogFormat?
        @Named("ApplicationLogLevel")
        public var applicationLogLevel: Amazon.Lambda.LoggingConfig.ApplicationLogLevel?
        @Named("SystemLogLevel")
        public var systemLogLevel: Amazon.Lambda.LoggingConfig.SystemLogLevel?
        @Named("LogGroup")
        public var logGroup: String?

        public init(
            logFormat: Amazon.Lambda.LoggingConfig.LogFormat? = nil,
            applicationLogLevel: Amazon.Lambda.LoggingConfig.ApplicationLogLevel? = nil,
            systemLogLevel: Amazon.Lambda.LoggingConfig.SystemLogLevel? = nil,
            logGroup: String? = nil
        ) {
            self.logFormat = logFormat
            self.applicationLogLevel = applicationLogLevel
            self.systemLogLevel = systemLogLevel
            self.logGroup = logGroup
        }
    }
}

extension Amazon.Lambda.LoggingConfig.LogFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JSON": .json
            case "Text": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "JSON"
        case .text: "Text"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.LoggingConfig.ApplicationLogLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRACE": .trace
            case "DEBUG": .debug
            case "INFO": .info
            case "WARN": .warn
            case "ERROR": .error
            case "FATAL": .fatal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trace: "TRACE"
        case .debug: "DEBUG"
        case .info: "INFO"
        case .warn: "WARN"
        case .error: "ERROR"
        case .fatal: "FATAL"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.LoggingConfig.SystemLogLevel {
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

extension Amazon.Lambda.LoggingConfig {
    public enum LogFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case text
        case other(String)
    }
}

extension Amazon.Lambda.LoggingConfig {
    public enum ApplicationLogLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case debug
        case info
        case warn
        case error
        case fatal
        case other(String)
    }
}

extension Amazon.Lambda.LoggingConfig {
    public enum SystemLogLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debug
        case info
        case warn
        case other(String)
    }
}
