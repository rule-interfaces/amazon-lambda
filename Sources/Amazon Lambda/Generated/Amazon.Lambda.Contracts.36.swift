public import Amazon_Lambda_Types
public import Byte
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonLambdaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DurableExecutionCallbacks: DurableExecutionCallbacks.Interface, Sendable {
        public protocol Interface {
            func sendDurableExecutionCallbackFailure(
                callbackId: String,
                _ request: AmazonLambdaContracts.API.DurableExecutionCallbacks.Request.SendDurableExecutionCallbackFailure
            ) async throws(Amazon.Lambda.Failure)
            func sendDurableExecutionCallbackHeartbeat(callbackId: String) async throws(Amazon.Lambda.Failure)
            func sendDurableExecutionCallbackSuccess(callbackId: String, _ request: [Byte]) async throws(Amazon.Lambda.Failure)
        }
    }
}

extension AmazonLambdaContracts.API.DurableExecutionCallbacks: HTTP.Interface {}

extension AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackFailure: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2025-12-01/durable-execution-callbacks"
        \.callbackId
        "fail"
        HTTP.Body.json(AmazonLambdaContracts.API.DurableExecutionCallbacks.Request.SendDurableExecutionCallbackFailure.self)
    }
}

extension AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackHeartbeat: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2025-12-01/durable-execution-callbacks"
        \.callbackId
        "heartbeat"
    }
}

extension AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackSuccess: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2025-12-01/durable-execution-callbacks"
        \.callbackId
        "succeed"
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension AmazonLambdaContracts.API.DurableExecutionCallbacks {
    public enum Request {}
}

extension AmazonLambdaContracts.API.DurableExecutionCallbacks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendDurableExecutionCallbackFailure: Hashable, Sendable, JSON.Coded {
        @Named("ErrorMessage")
        public var errorMessage: String?
        @Named("ErrorType")
        public var errorType: String?
        @Named("ErrorData")
        public var errorData: String?
        @Named("StackTrace")
        public var stackTrace: [String]?

        public init(errorMessage: String? = nil, errorType: String? = nil, errorData: String? = nil, stackTrace: [String]? = nil) {
            self.errorMessage = errorMessage
            self.errorType = errorType
            self.errorData = errorData
            self.stackTrace = stackTrace
        }
    }
}

extension AmazonLambdaContracts.API.DurableExecutionCallbacks.Request.SendDurableExecutionCallbackFailure: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "errorMessage": errorMessage.map { _ in "hidden" } as Any,
                "errorType": errorType.map { _ in "hidden" } as Any,
                "errorData": errorData.map { _ in "hidden" } as Any,
                "stackTrace": stackTrace.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
