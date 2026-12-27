public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct Concurrency: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var concurrency: Amazon.Lambda.Path.Function.Concurrency { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.Concurrency {
    public func putFunctionConcurrency(reservedConcurrentExecutions: Int32) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.Concurrency {
        try await self.contract.functions.concurrency.putFunctionConcurrency(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Concurrency.Request.PutFunctionConcurrency(reservedConcurrentExecutions: reservedConcurrentExecutions)
        )
    }

    public func deleteFunctionConcurrency() async throws(Amazon.Lambda.Failure) { try await self.contract.functions.concurrency.deleteFunctionConcurrency(functionName: self.functionName) }

    public func getFunctionConcurrency() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetFunctionConcurrencyResponse {
        try await self.contract.functions.concurrency.getFunctionConcurrency(functionName: self.functionName)
    }
}
