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
        statementId: String,
        action: String,
        principal: String,
        qualifier: String? = nil,
        sourceArn: String? = nil,
        functionUrlAuthType: AmazonLambdaContracts.API.Functions.Policy.Request.AddPermission.FunctionUrlAuthType? = nil,
        invokedViaFunctionUrl: Bool? = nil,
        sourceAccount: String? = nil,
        eventSourceToken: String? = nil,
        revisionId: String? = nil,
        principalOrgId: String? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.AddPermissionResponse {
        try await self.contract.functions.policy.addPermission(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Policy.Request.AddPermissionQuery(qualifier: qualifier),
            AmazonLambdaContracts.API.Functions.Policy.Request.AddPermission(
                statementId: statementId,
                action: action,
                principal: principal,
                sourceArn: sourceArn,
                functionUrlAuthType: functionUrlAuthType,
                invokedViaFunctionUrl: invokedViaFunctionUrl,
                sourceAccount: sourceAccount,
                eventSourceToken: eventSourceToken,
                revisionId: revisionId,
                principalOrgId: principalOrgId
            )
        )
    }
}
