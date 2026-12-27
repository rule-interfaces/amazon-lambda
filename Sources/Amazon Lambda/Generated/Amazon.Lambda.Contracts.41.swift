public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct DurableExecutions: Sendable {
        package let contract: AmazonLambdaContracts.API
    }
}

extension Amazon.Lambda.Path {
    public var durableExecutions: Amazon.Lambda.Path.DurableExecutions { .init(contract: contract) }
}
