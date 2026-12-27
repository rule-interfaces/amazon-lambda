public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct Resource: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let resource: String
    }
}

extension Amazon.Lambda.Path {
    public func resource(_ resource: String) -> Amazon.Lambda.Path.Resource { .init(contract: contract, resource: resource) }
}

extension Amazon.Lambda.Path.Resource {
    public func listTags() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListTagsResponse { try await self.contract.tags.listTags(resource: self.resource) }

    public func tagResource(tags: [String: String]) async throws(Amazon.Lambda.Failure) {
        try await self.contract.tags.tagResource(resource: self.resource, AmazonLambdaContracts.API.Tags.Request.TagResource(tags: tags))
    }

    public func untagResource(tagKeys: [String]) async throws(Amazon.Lambda.Failure) {
        try await self.contract.tags.untagResource(resource: self.resource, AmazonLambdaContracts.API.Tags.Request.UntagResourceQuery(tagKeys: tagKeys))
    }
}
