public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct Functions: Sendable {
        package let contract: AmazonLambdaContracts.API
    }
}

extension Amazon.Lambda.Path {
    public var functions: Amazon.Lambda.Path.Functions { .init(contract: contract) }
}

extension Amazon.Lambda.Path.Functions {
    public func listFunctions(
        masterRegion: String? = nil,
        functionVersion: String? = nil,
        marker: String? = nil,
        maxItems: Int32? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListFunctionsResponse {
        try await self.contract.functions.listFunctions(
            AmazonLambdaContracts.API.Functions.Request.ListFunctionsQuery(masterRegion: masterRegion, functionVersion: functionVersion, marker: marker, maxItems: maxItems)
        )
    }

    public func createFunction(
        functionName: String,
        role: String,
        code: Amazon.Lambda.FunctionCode,
        runtime: AmazonLambdaContracts.API.Functions.Request.CreateFunction.Runtime? = nil,
        handler: String? = nil,
        description: String? = nil,
        timeout: Int32? = nil,
        memorySize: Int32? = nil,
        publish: Bool? = nil,
        publishTo: String? = nil,
        vpcConfig: Amazon.Lambda.VpcConfig? = nil,
        packageType: AmazonLambdaContracts.API.Functions.Request.CreateFunction.PackageType? = nil,
        deadLetterConfig: Amazon.Lambda.DeadLetterConfig? = nil,
        environment: Amazon.Lambda.Environment? = nil,
        kmsKeyArn: String? = nil,
        tracingConfig: Amazon.Lambda.TracingConfig? = nil,
        tags: [String: String]? = nil,
        layers: [String]? = nil,
        fileSystemConfigs: [Amazon.Lambda.FileSystemConfig]? = nil,
        codeSigningConfigArn: String? = nil,
        imageConfig: Amazon.Lambda.ImageConfig? = nil,
        architectures: [AmazonLambdaContracts.API.Functions.Request.CreateFunction.Architectures]? = nil,
        ephemeralStorage: Amazon.Lambda.EphemeralStorage? = nil,
        snapStart: Amazon.Lambda.SnapStart? = nil,
        loggingConfig: Amazon.Lambda.LoggingConfig? = nil,
        tenancyConfig: Amazon.Lambda.TenancyConfig? = nil,
        capacityProviderConfig: Amazon.Lambda.CapacityProviderConfig? = nil,
        durableConfig: Amazon.Lambda.DurableConfig? = nil,
        runtimeConfig: Amazon.Lambda.FunctionRuntimeConfig? = nil,
        acceleratorConfig: Amazon.Lambda.AcceleratorConfig? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionConfiguration {
        try await self.contract.functions.createFunction(
            AmazonLambdaContracts.API.Functions.Request.CreateFunction(
                functionName: functionName,
                role: role,
                code: code,
                runtime: runtime,
                handler: handler,
                description: description,
                timeout: timeout,
                memorySize: memorySize,
                publish: publish,
                publishTo: publishTo,
                vpcConfig: vpcConfig,
                packageType: packageType,
                deadLetterConfig: deadLetterConfig,
                environment: environment,
                kmsKeyArn: kmsKeyArn,
                tracingConfig: tracingConfig,
                tags: tags,
                layers: layers,
                fileSystemConfigs: fileSystemConfigs,
                codeSigningConfigArn: codeSigningConfigArn,
                imageConfig: imageConfig,
                architectures: architectures,
                ephemeralStorage: ephemeralStorage,
                snapStart: snapStart,
                loggingConfig: loggingConfig,
                tenancyConfig: tenancyConfig,
                capacityProviderConfig: capacityProviderConfig,
                durableConfig: durableConfig,
                runtimeConfig: runtimeConfig,
                acceleratorConfig: acceleratorConfig
            )
        )
    }
}
