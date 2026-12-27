public import Amazon_Lambda_Types
public import Byte

extension Amazon.Lambda.Path {
    public struct Callback: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let callbackId: String
    }
}

extension Amazon.Lambda.Path {
    public func callback(_ callbackId: String) -> Amazon.Lambda.Path.Callback { .init(contract: contract, callbackId: callbackId) }
}

extension Amazon.Lambda.Path.Callback {
    public func sendDurableExecutionCallbackFailure(errorMessage: String? = nil, errorType: String? = nil, errorData: String? = nil, stackTrace: [String]? = nil) async throws(Amazon.Lambda.Failure) {
        try await self.contract.durableExecutionCallbacks.sendDurableExecutionCallbackFailure(
            callbackId: self.callbackId,
            AmazonLambdaContracts.API.DurableExecutionCallbacks.Request.SendDurableExecutionCallbackFailure(
                errorMessage: errorMessage,
                errorType: errorType,
                errorData: errorData,
                stackTrace: stackTrace
            )
        )
    }

    public func sendDurableExecutionCallbackHeartbeat() async throws(Amazon.Lambda.Failure) {
        try await self.contract.durableExecutionCallbacks.sendDurableExecutionCallbackHeartbeat(callbackId: self.callbackId)
    }

    public func sendDurableExecutionCallbackSuccess(_ request: [Byte]) async throws(Amazon.Lambda.Failure) {
        try await self.contract.durableExecutionCallbacks.sendDurableExecutionCallbackSuccess(callbackId: self.callbackId, request)
    }
}
