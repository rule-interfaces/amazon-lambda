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
    public struct RecursionConfig: RecursionConfig.Interface, Sendable {
        public protocol Interface {
            func getFunctionRecursionConfig(functionName: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetFunctionRecursionConfigResponse
            func putFunctionRecursionConfig(
                functionName: String,
                _ request: AmazonLambdaContracts.API.Functions.RecursionConfig.Request.PutFunctionRecursionConfig
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PutFunctionRecursionConfigResponse
        }
    }
}

extension AmazonLambdaContracts.API.Functions.RecursionConfig: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.RecursionConfig.GetFunctionRecursionConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2024-08-31/functions"
        \.functionName
        "recursion-config"
    }
}

extension AmazonLambdaContracts.API.Functions.RecursionConfig.PutFunctionRecursionConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2024-08-31/functions"
        \.functionName
        "recursion-config"
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.RecursionConfig.Request.PutFunctionRecursionConfig.self)
    }
}

extension AmazonLambdaContracts.API.Functions.RecursionConfig {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.RecursionConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutFunctionRecursionConfig: Hashable, Sendable, JSON.Coded {
        @Named("RecursiveLoop")
        public var recursiveLoop: AmazonLambdaContracts.API.Functions.RecursionConfig.Request.PutFunctionRecursionConfig.RecursiveLoop

        public init(recursiveLoop: AmazonLambdaContracts.API.Functions.RecursionConfig.Request.PutFunctionRecursionConfig.RecursiveLoop) {
            self.recursiveLoop = recursiveLoop
        }
    }
}

extension AmazonLambdaContracts.API.Functions.RecursionConfig.Request.PutFunctionRecursionConfig.RecursiveLoop {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Allow": .allow
            case "Terminate": .terminate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "Allow"
        case .terminate: "Terminate"
        case .other(let value): value
        }
    }
}

extension AmazonLambdaContracts.API.Functions.RecursionConfig.Request.PutFunctionRecursionConfig {
    public enum RecursiveLoop: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case terminate
        case other(String)
    }
}
