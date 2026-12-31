public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct EventInvokeConfig: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var eventInvokeConfig: Amazon.Lambda.Path.Function.EventInvokeConfig { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.EventInvokeConfig {
    public func getFunctionEventInvokeConfig(qualifier: String? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionEventInvokeConfig {
        try await self.contract.functions.eventInvokeConfig.getFunctionEventInvokeConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.GetFunctionEventInvokeConfigQuery(qualifier: qualifier)
        )
    }

    public func updateFunctionEventInvokeConfig(
        qualifier: String? = nil,
        maximumRetryAttempts: Int32? = nil,
        maximumEventAgeInSeconds: Int32? = nil,
        destinationConfig: Amazon.Lambda.DestinationConfig? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionEventInvokeConfig {
        try await self.contract.functions.eventInvokeConfig.updateFunctionEventInvokeConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.UpdateFunctionEventInvokeConfigQuery(qualifier: qualifier),
            AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.UpdateFunctionEventInvokeConfig(
                maximumRetryAttempts: maximumRetryAttempts,
                maximumEventAgeInSeconds: maximumEventAgeInSeconds,
                destinationConfig: destinationConfig
            )
        )
    }

    public func putFunctionEventInvokeConfig(
        qualifier: String? = nil,
        maximumRetryAttempts: Int32? = nil,
        maximumEventAgeInSeconds: Int32? = nil,
        destinationConfig: Amazon.Lambda.DestinationConfig? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionEventInvokeConfig {
        try await self.contract.functions.eventInvokeConfig.putFunctionEventInvokeConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.PutFunctionEventInvokeConfigQuery(qualifier: qualifier),
            AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.PutFunctionEventInvokeConfig(
                maximumRetryAttempts: maximumRetryAttempts,
                maximumEventAgeInSeconds: maximumEventAgeInSeconds,
                destinationConfig: destinationConfig
            )
        )
    }

    public func deleteFunctionEventInvokeConfig(qualifier: String? = nil) async throws(Amazon.Lambda.Failure) {
        try await self.contract.functions.eventInvokeConfig.deleteFunctionEventInvokeConfig(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.DeleteFunctionEventInvokeConfigQuery(qualifier: qualifier)
        )
    }
}
