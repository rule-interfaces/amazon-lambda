public import Amazon_Lambda_Types
public import Async_Sequence
public import Byte
public import HTTP
public import HTTP_Router_Reply

extension Amazon.Lambda.Path {
    public struct Function: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path {
    public func function(_ functionName: String) -> Amazon.Lambda.Path.Function { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function {
    public func getFunction(qualifier: String? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetFunctionResponse {
        try await self.contract.functions.getFunction(functionName: self.functionName, AmazonLambdaContracts.API.Functions.Request.GetFunctionQuery(qualifier: qualifier))
    }

    public func deleteFunction(qualifier: String? = nil) async throws(Amazon.Lambda.Failure) {
        _ = try await self.contract.functions.deleteFunction(functionName: self.functionName, AmazonLambdaContracts.API.Functions.Request.DeleteFunctionQuery(qualifier: qualifier))
    }

    public func invoke(
        _ query: AmazonLambdaContracts.API.Functions.Request.InvokeQuery,
        _ headers: AmazonLambdaContracts.API.Functions.Request.InvokeHeaders,
        _ request: [Byte]
    ) async throws(Amazon.Lambda.Failure) -> [Byte] {
        try await self.contract.functions.invoke(functionName: self.functionName, query, headers, request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func invokeAsync(_ request: [Byte]) async throws(Amazon.Lambda.Failure) { _ = try await self.contract.functions.invokeAsync(functionName: self.functionName, request) }

    public func invokeWithResponseStream(
        _ query: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamQuery,
        _ headers: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders,
        _ request: [Byte]
    ) async throws(Amazon.Lambda.Failure) -> Async.Sequence.Witness<Amazon.Lambda.InvokeWithResponseStreamResponseEvent, Amazon.Lambda.Failure> {
        try await self.contract.functions.invokeWithResponseStream(functionName: self.functionName, query, headers, request).body
    }

    public func deleteFunctionReply(qualifier: String? = nil) async throws(Amazon.Lambda.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.functions.deleteFunction(functionName: self.functionName, AmazonLambdaContracts.API.Functions.Request.DeleteFunctionQuery(qualifier: qualifier))
    }

    public func invokeReply(
        _ query: AmazonLambdaContracts.API.Functions.Request.InvokeQuery,
        _ headers: AmazonLambdaContracts.API.Functions.Request.InvokeHeaders,
        _ request: [Byte]
    ) async throws(Amazon.Lambda.Failure) -> HTTP.Reply.Message<AmazonLambdaContracts.API.Functions.Reply.InvokeHeaders, [Byte]> {
        try await self.contract.functions.invoke(functionName: self.functionName, query, headers, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func invokeAsyncReply(_ request: [Byte]) async throws(Amazon.Lambda.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.functions.invokeAsync(functionName: self.functionName, request)
    }

    public func invokeWithResponseStreamReply(
        _ query: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamQuery,
        _ headers: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders,
        _ request: [Byte]
    ) async throws(Amazon.Lambda.Failure)
        -> HTTP.Reply.Message<
            AmazonLambdaContracts.API.Functions.Reply.InvokeWithResponseStreamHeaders,
            Async.Sequence.Witness<Amazon.Lambda.InvokeWithResponseStreamResponseEvent, Amazon.Lambda.Failure>
        >
    {
        try await self.contract.functions.invokeWithResponseStream(functionName: self.functionName, query, headers, request)
    }
}
