public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct Tags: Sendable {
        package let contract: AmazonLambdaContracts.API
    }
}

extension Amazon.Lambda.Path {
    public var tags: Amazon.Lambda.Path.Tags { .init(contract: contract) }
}
