public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct Configuration: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var configuration: Amazon.Lambda.Path.Function.Configuration { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.Configuration {
    public func getFunctionConfiguration(qualifier: String? = nil) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionConfiguration {
        try await self.contract.functions.configuration.getFunctionConfiguration(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Configuration.Request.GetFunctionConfigurationQuery(qualifier: qualifier)
        )
    }

    public func updateFunctionConfiguration(
        role: String? = nil,
        handler: String? = nil,
        description: String? = nil,
        timeout: Int32? = nil,
        memorySize: Int32? = nil,
        vpcConfig: Amazon.Lambda.VpcConfig? = nil,
        environment: Amazon.Lambda.Environment? = nil,
        runtime: AmazonLambdaContracts.API.Functions.Configuration.Request.UpdateFunctionConfiguration.Runtime? = nil,
        deadLetterConfig: Amazon.Lambda.DeadLetterConfig? = nil,
        kmsKeyArn: String? = nil,
        tracingConfig: Amazon.Lambda.TracingConfig? = nil,
        revisionId: String? = nil,
        layers: [String]? = nil,
        fileSystemConfigs: [Amazon.Lambda.FileSystemConfig]? = nil,
        imageConfig: Amazon.Lambda.ImageConfig? = nil,
        ephemeralStorage: Amazon.Lambda.EphemeralStorage? = nil,
        snapStart: Amazon.Lambda.SnapStart? = nil,
        loggingConfig: Amazon.Lambda.LoggingConfig? = nil,
        capacityProviderConfig: Amazon.Lambda.CapacityProviderConfig? = nil,
        durableConfig: Amazon.Lambda.DurableConfig? = nil,
        runtimeConfig: Amazon.Lambda.FunctionRuntimeConfig? = nil,
        acceleratorConfig: Amazon.Lambda.AcceleratorConfig? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionConfiguration {
        try await self.contract.functions.configuration.updateFunctionConfiguration(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.Configuration.Request.UpdateFunctionConfiguration(
                role: role,
                handler: handler,
                description: description,
                timeout: timeout,
                memorySize: memorySize,
                vpcConfig: vpcConfig,
                environment: environment,
                runtime: runtime,
                deadLetterConfig: deadLetterConfig,
                kmsKeyArn: kmsKeyArn,
                tracingConfig: tracingConfig,
                revisionId: revisionId,
                layers: layers,
                fileSystemConfigs: fileSystemConfigs,
                imageConfig: imageConfig,
                ephemeralStorage: ephemeralStorage,
                snapStart: snapStart,
                loggingConfig: loggingConfig,
                capacityProviderConfig: capacityProviderConfig,
                durableConfig: durableConfig,
                runtimeConfig: runtimeConfig,
                acceleratorConfig: acceleratorConfig
            )
        )
    }
}
