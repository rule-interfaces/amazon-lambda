public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct ResourceArn: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let resourceArn: String
    }
}

extension Amazon.Lambda.Path {
    public func resourceArn(_ resourceArn: String) -> Amazon.Lambda.Path.ResourceArn { .init(contract: contract, resourceArn: resourceArn) }
}

extension Amazon.Lambda.Path.ResourceArn {
    public func getResourcePolicy() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetResourcePolicyResponse {
        try await self.contract.resourcePolicy.getResourcePolicy(resourceArn: self.resourceArn)
    }

    public func putResourcePolicy(policy: String, revisionId: String? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PutResourcePolicyResponse {
        try await self.contract.resourcePolicy.putResourcePolicy(
            resourceArn: self.resourceArn,
            AmazonLambdaContracts.API.ResourcePolicy.Request.PutResourcePolicy(policy: policy, revisionId: revisionId)
        )
    }

    public func deleteResourcePolicy(revisionId: String? = nil) async throws(Amazon.Lambda.Failure) {
        try await self.contract.resourcePolicy.deleteResourcePolicy(resourceArn: self.resourceArn, AmazonLambdaContracts.API.ResourcePolicy.Request.DeleteResourcePolicyQuery(revisionId: revisionId))
    }
}
