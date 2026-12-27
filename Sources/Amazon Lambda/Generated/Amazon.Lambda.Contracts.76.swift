public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct Statement: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
        package let statementId: String
    }
}

extension Amazon.Lambda.Path.Function {
    public func statement(_ statementId: String) -> Amazon.Lambda.Path.Function.Statement { .init(contract: contract, functionName: functionName, statementId: statementId) }
}

extension Amazon.Lambda.Path.Function.Statement {
    public func removePermission(qualifier: String? = nil, revisionId: String? = nil) async throws(Amazon.Lambda.Failure) {
        try await self.contract.functions.policy.removePermission(
            functionName: self.functionName,
            statementId: self.statementId,
            AmazonLambdaContracts.API.Functions.Policy.Request.RemovePermissionQuery(qualifier: qualifier, revisionId: revisionId)
        )
    }
}
