public import Amazon_Lambda_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonLambdaContracts.API.Functions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Url: Url.Interface, Sendable {
        public protocol Interface {
            func getFunctionUrlConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.Url.Request.GetFunctionUrlConfigQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetFunctionUrlConfigResponse
            func createFunctionUrlConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfigQuery,
                _ request: AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.CreateFunctionUrlConfigResponse
            func updateFunctionUrlConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfigQuery,
                _ request: AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.UpdateFunctionUrlConfigResponse
            func deleteFunctionUrlConfig(functionName: String, _ query: AmazonLambdaContracts.API.Functions.Url.Request.DeleteFunctionUrlConfigQuery) async throws(Amazon.Lambda.Failure)
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Url: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.Url.GetFunctionUrlConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2021-10-31/functions"
        \.functionName
        "url"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Url.Request.GetFunctionUrlConfigQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Url.CreateFunctionUrlConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2021-10-31/functions"
        \.functionName
        "url"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfigQuery.self)
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Url.UpdateFunctionUrlConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2021-10-31/functions"
        \.functionName
        "url"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfigQuery.self)
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Url.DeleteFunctionUrlConfig: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2021-10-31/functions"
        \.functionName
        "url"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Url.Request.DeleteFunctionUrlConfigQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Url {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.Url.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFunctionUrlConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Url.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateFunctionUrlConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Url.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFunctionUrlConfig: Hashable, Sendable, JSON.Coded {
        @Named("AuthType")
        public var authType: AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig.AuthType
        @Named("Cors")
        public var cors: Amazon.Lambda.Cors?
        @Named("InvokeMode")
        public var invokeMode: AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig.InvokeMode?

        public init(
            authType: AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig.AuthType,
            cors: Amazon.Lambda.Cors? = nil,
            invokeMode: AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig.InvokeMode? = nil
        ) {
            self.authType = authType
            self.cors = cors
            self.invokeMode = invokeMode
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Url.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateFunctionUrlConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Url.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFunctionUrlConfig: Hashable, Sendable, JSON.Coded {
        @Named("AuthType")
        public var authType: AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig.AuthType?
        @Named("Cors")
        public var cors: Amazon.Lambda.Cors?
        @Named("InvokeMode")
        public var invokeMode: AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig.InvokeMode?

        public init(
            authType: AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig.AuthType? = nil,
            cors: Amazon.Lambda.Cors? = nil,
            invokeMode: AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig.InvokeMode? = nil
        ) {
            self.authType = authType
            self.cors = cors
            self.invokeMode = invokeMode
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Url.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteFunctionUrlConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig.AuthType {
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

extension AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig.InvokeMode {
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

extension AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case awsIam
        case other(String)
    }
}

extension AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig {
    public enum InvokeMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buffered
        case responseStream
        case other(String)
    }
}

extension AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig.AuthType {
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

extension AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig.InvokeMode {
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

extension AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case awsIam
        case other(String)
    }
}

extension AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig {
    public enum InvokeMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buffered
        case responseStream
        case other(String)
    }
}
