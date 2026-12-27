import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3FilesConfig: Hashable, Sendable, JSON.Coded {
        @Named("DirectS3Read")
        public var directS3Read: Amazon.Lambda.S3FilesConfig.DirectS3Read?

        public init(directS3Read: Amazon.Lambda.S3FilesConfig.DirectS3Read? = nil) {
            self.directS3Read = directS3Read
        }
    }
}

extension Amazon.Lambda.S3FilesConfig.DirectS3Read {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            case "AUTO": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .auto: "AUTO"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.S3FilesConfig {
    public enum DirectS3Read: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case auto
        case other(String)
    }
}
