public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct Policy: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var policy: Amazon.Lambda.Path.Function.Policy { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.Policy {
    public func getPolicy(qualifier: String? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetPolicyResponse {
        try await self.contract.functions.policy.getPolicy(functionName: self.functionName, AmazonLambdaContracts.API.Functions.Policy.Request.GetPolicyQuery(qualifier: qualifier))
    }

    public func addPermission(
        _ query: AmazonLambdaContracts.API.Functions.Policy.Request.AddPermissionQuery,
        _ request: AmazonLambdaContracts.API.Functions.Policy.Request.AddPermission
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.AddPermissionResponse {
        try await self.contract.functions.policy.addPermission(functionName: self.functionName, query, request)
    }
}
