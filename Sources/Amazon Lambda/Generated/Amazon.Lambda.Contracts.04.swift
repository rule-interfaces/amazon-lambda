public import Amazon_Lambda_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonLambdaContracts.API.Functions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProvisionedConcurrency: ProvisionedConcurrency.Interface, Sendable {
        public protocol Interface {
            func listProvisionedConcurrencyConfigs(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.ListProvisionedConcurrencyConfigsQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListProvisionedConcurrencyConfigsResponse
            func getProvisionedConcurrencyConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.GetProvisionedConcurrencyConfigQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetProvisionedConcurrencyConfigResponse
            func putProvisionedConcurrencyConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.PutProvisionedConcurrencyConfigQuery,
                _ request: AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.PutProvisionedConcurrencyConfig
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PutProvisionedConcurrencyConfigResponse
            func deleteProvisionedConcurrencyConfig(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.DeleteProvisionedConcurrencyConfigQuery
            ) async throws(Amazon.Lambda.Failure)
        }
    }
}

extension AmazonLambdaContracts.API.Functions.ProvisionedConcurrency: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.ListProvisionedConcurrencyConfigs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2019-09-30/functions"
        \.functionName
        "provisioned-concurrency"
        HTTP.Query.Pair("List", "ALL")
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.ListProvisionedConcurrencyConfigsQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.GetProvisionedConcurrencyConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2019-09-30/functions"
        \.functionName
        "provisioned-concurrency"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.GetProvisionedConcurrencyConfigQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.PutProvisionedConcurrencyConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2019-09-30/functions"
        \.functionName
        "provisioned-concurrency"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.PutProvisionedConcurrencyConfigQuery.self)
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.PutProvisionedConcurrencyConfig.self)
    }
}

extension AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.DeleteProvisionedConcurrencyConfig: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2019-09-30/functions"
        \.functionName
        "provisioned-concurrency"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.DeleteProvisionedConcurrencyConfigQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.ProvisionedConcurrency {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListProvisionedConcurrencyConfigsQuery: Hashable, Sendable, Form.Coded {
        @Named("Marker")
        public var marker: String?
        @Named("MaxItems")
        public var maxItems: Int32?

        public init(marker: String? = nil, maxItems: Int32? = nil) {
            self.marker = marker
            self.maxItems = maxItems
        }
    }
}

extension AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetProvisionedConcurrencyConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String

        public init(qualifier: String) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutProvisionedConcurrencyConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String

        public init(qualifier: String) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutProvisionedConcurrencyConfig: Hashable, Sendable, JSON.Coded {
        @Named("ProvisionedConcurrentExecutions")
        public var provisionedConcurrentExecutions: Int32

        public init(provisionedConcurrentExecutions: Int32) {
            self.provisionedConcurrentExecutions = provisionedConcurrentExecutions
        }
    }
}

extension AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteProvisionedConcurrencyConfigQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String

        public init(qualifier: String) {
            self.qualifier = qualifier
        }
    }
}
