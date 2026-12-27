import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFunctionUrlConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("FunctionUrl")
        public var functionUrl: String
        @Named("FunctionArn")
        public var functionArn: String
        @Named("AuthType")
        public var authType: Amazon.Lambda.UpdateFunctionUrlConfigResponse.AuthType
        @Named("CreationTime")
        public var creationTime: String
        @Named("LastModifiedTime")
        public var lastModifiedTime: String
        @Named("Cors")
        public var cors: Amazon.Lambda.Cors?
        @Named("InvokeMode")
        public var invokeMode: Amazon.Lambda.UpdateFunctionUrlConfigResponse.InvokeMode?

        public init(
            functionUrl: String,
            functionArn: String,
            authType: Amazon.Lambda.UpdateFunctionUrlConfigResponse.AuthType,
            creationTime: String,
            lastModifiedTime: String,
            cors: Amazon.Lambda.Cors? = nil,
            invokeMode: Amazon.Lambda.UpdateFunctionUrlConfigResponse.InvokeMode? = nil
        ) {
            self.functionUrl = functionUrl
            self.functionArn = functionArn
            self.authType = authType
            self.creationTime = creationTime
            self.lastModifiedTime = lastModifiedTime
            self.cors = cors
            self.invokeMode = invokeMode
        }
    }
}

extension Amazon.Lambda.UpdateFunctionUrlConfigResponse.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "AWS_IAM": .awsIam
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .awsIam: "AWS_IAM"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.UpdateFunctionUrlConfigResponse.InvokeMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUFFERED": .buffered
            case "RESPONSE_STREAM": .responseStream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buffered: "BUFFERED"
        case .responseStream: "RESPONSE_STREAM"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.UpdateFunctionUrlConfigResponse {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case awsIam
        case other(String)
    }
}

extension Amazon.Lambda.UpdateFunctionUrlConfigResponse {
    public enum InvokeMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buffered
        case responseStream
        case other(String)
    }
}
