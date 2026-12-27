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
    public struct EventInvokeConfig: EventInvokeConfig.Interface, Sendable {
        public protocol Interface {
            var list: AmazonLambdaContracts.API.Functions.EventInvokeConfig.List { get }
            func getFunctionEventInvokeConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.GetFunctionEventInvokeConfigQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionEventInvokeConfig
            func updateFunctionEventInvokeConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.UpdateFunctionEventInvokeConfigQuery,
                _ request: AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.UpdateFunctionEventInvokeConfig
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionEventInvokeConfig
            func putFunctionEventInvokeConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.PutFunctionEventInvokeConfigQuery,
                _ request: AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.PutFunctionEventInvokeConfig
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionEventInvokeConfig
            func deleteFunctionEventInvokeConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.DeleteFunctionEventInvokeConfigQuery
            ) async throws(Amazon.Lambda.Failure)
        }
    }
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.GetFunctionEventInvokeConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2019-09-25/functions"
        \.functionName
        "event-invoke-config"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.GetFunctionEventInvokeConfigQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.UpdateFunctionEventInvokeConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2019-09-25/functions"
        \.functionName
        "event-invoke-config"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.UpdateFunctionEventInvokeConfigQuery.self)
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.UpdateFunctionEventInvokeConfig.self)
    }
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.PutFunctionEventInvokeConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2019-09-25/functions"
        \.functionName
        "event-invoke-config"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.PutFunctionEventInvokeConfigQuery.self)
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.PutFunctionEventInvokeConfig.self)
    }
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.DeleteFunctionEventInvokeConfig: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2019-09-25/functions"
        \.functionName
        "event-invoke-config"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.DeleteFunctionEventInvokeConfigQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFunctionEventInvokeConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateFunctionEventInvokeConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFunctionEventInvokeConfig: Hashable, Sendable, JSON.Coded {
        @Named("MaximumRetryAttempts")
        public var maximumRetryAttempts: Int32?
        @Named("MaximumEventAgeInSeconds")
        public var maximumEventAgeInSeconds: Int32?
        @Named("DestinationConfig")
        public var destinationConfig: Amazon.Lambda.DestinationConfig?

        public init(maximumRetryAttempts: Int32? = nil, maximumEventAgeInSeconds: Int32? = nil, destinationConfig: Amazon.Lambda.DestinationConfig? = nil) {
            self.maximumRetryAttempts = maximumRetryAttempts
            self.maximumEventAgeInSeconds = maximumEventAgeInSeconds
            self.destinationConfig = destinationConfig
        }
    }
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutFunctionEventInvokeConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutFunctionEventInvokeConfig: Hashable, Sendable, JSON.Coded {
        @Named("MaximumRetryAttempts")
        public var maximumRetryAttempts: Int32?
        @Named("MaximumEventAgeInSeconds")
        public var maximumEventAgeInSeconds: Int32?
        @Named("DestinationConfig")
        public var destinationConfig: Amazon.Lambda.DestinationConfig?

        public init(maximumRetryAttempts: Int32? = nil, maximumEventAgeInSeconds: Int32? = nil, destinationConfig: Amazon.Lambda.DestinationConfig? = nil) {
            self.maximumRetryAttempts = maximumRetryAttempts
            self.maximumEventAgeInSeconds = maximumEventAgeInSeconds
            self.destinationConfig = destinationConfig
        }
    }
}

extension AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteFunctionEventInvokeConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}
