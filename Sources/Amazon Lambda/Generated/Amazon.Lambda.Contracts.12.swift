public import Amazon_Lambda_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonLambdaContracts.API.Functions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Concurrency: Concurrency.Interface, Sendable {
        public protocol Interface {
            func putFunctionConcurrency(
                functionName: String,
                _ request: AmazonLambdaContracts.API.Functions.Concurrency.Request.PutFunctionConcurrency
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.Concurrency
            func deleteFunctionConcurrency(functionName: String) async throws(Amazon.Lambda.Failure)
            func getFunctionConcurrency(functionName: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetFunctionConcurrencyResponse
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Concurrency: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.Concurrency.PutFunctionConcurrency: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2017-10-31/functions"
        \.functionName
        "concurrency"
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.Concurrency.Request.PutFunctionConcurrency.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Concurrency.DeleteFunctionConcurrency: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2017-10-31/functions"
        \.functionName
        "concurrency"
    }
}

extension AmazonLambdaContracts.API.Functions.Concurrency.GetFunctionConcurrency: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2019-09-30/functions"
        \.functionName
        "concurrency"
    }
}

extension AmazonLambdaContracts.API.Functions.Concurrency {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.Concurrency.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutFunctionConcurrency: Hashable, Sendable, JSON.Coded {
        @Named("ReservedConcurrentExecutions")
        public var reservedConcurrentExecutions: Int32

        public init(reservedConcurrentExecutions: Int32) {
            self.reservedConcurrentExecutions = reservedConcurrentExecutions
        }
    }
}
