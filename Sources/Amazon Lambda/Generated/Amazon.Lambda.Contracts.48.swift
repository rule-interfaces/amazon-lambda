public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct DurableExecutionCallbacks: Sendable {
        package let contract: AmazonLambdaContracts.API
    }
}

extension Amazon.Lambda.Path {
    public var durableExecutionCallbacks: Amazon.Lambda.Path.DurableExecutionCallbacks { .init(contract: contract) }
}
