public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct ResourcePolicy: Sendable {
        package let contract: AmazonLambdaContracts.API
    }
}

extension Amazon.Lambda.Path {
    public var resourcePolicy: Amazon.Lambda.Path.ResourcePolicy { .init(contract: contract) }
}
