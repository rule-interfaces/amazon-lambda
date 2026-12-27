public import Amazon_Lambda_Types

extension Amazon.Lambda {
    public struct Path: Sendable {
        package let contract: AmazonLambdaContracts.API

        public init(_ api: AmazonLambdaContracts.API) { contract = api }
    }
}
