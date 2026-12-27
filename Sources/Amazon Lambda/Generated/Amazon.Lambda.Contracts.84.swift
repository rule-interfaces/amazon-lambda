public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct Uuid: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let uuid: String
    }
}

extension Amazon.Lambda.Path {
    public func uuid(_ uuid: String) -> Amazon.Lambda.Path.Uuid { .init(contract: contract, uuid: uuid) }
}

extension Amazon.Lambda.Path.Uuid {
    public func getEventSourceMapping() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.EventSourceMappingConfiguration {
        try await self.contract.eventSourceMappings.getEventSourceMapping(uuid: self.uuid)
    }

    public func updateEventSourceMapping(
        functionName: String? = nil,
        enabled: Bool? = nil,
        batchSize: Int32? = nil,
        filterCriteria: Amazon.Lambda.FilterCriteria? = nil,
        kmsKeyArn: String? = nil,
        metricsConfig: Amazon.Lambda.EventSourceMappingMetricsConfig? = nil,
        loggingConfig: Amazon.Lambda.EventSourceMappingLoggingConfig? = nil,
        scalingConfig: Amazon.Lambda.ScalingConfig? = nil,
        maximumBatchingWindowInSeconds: Int32? = nil,
        parallelizationFactor: Int32? = nil,
        destinationConfig: Amazon.Lambda.DestinationConfig? = nil,
        maximumRecordAgeInSeconds: Int32? = nil,
        bisectBatchOnFunctionError: Bool? = nil,
        maximumRetryAttempts: Int32? = nil,
        tumblingWindowInSeconds: Int32? = nil,
        sourceAccessConfigurations: [Amazon.Lambda.SourceAccessConfiguration]? = nil,
        functionResponseTypes: [String]? = nil,
        amazonManagedKafkaEventSourceConfig: Amazon.Lambda.AmazonManagedKafkaEventSourceConfig? = nil,
        selfManagedKafkaEventSourceConfig: Amazon.Lambda.SelfManagedKafkaEventSourceConfig? = nil,
        documentDbEventSourceConfig: Amazon.Lambda.DocumentDBEventSourceConfig? = nil,
        provisionedPollerConfig: Amazon.Lambda.ProvisionedPollerConfig? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.EventSourceMappingConfiguration {
        try await self.contract.eventSourceMappings.updateEventSourceMapping(
            uuid: self.uuid,
            AmazonLambdaContracts.API.EventSourceMappings.Request.UpdateEventSourceMapping(
                functionName: functionName,
                enabled: enabled,
                batchSize: batchSize,
                filterCriteria: filterCriteria,
                kmsKeyArn: kmsKeyArn,
                metricsConfig: metricsConfig,
                loggingConfig: loggingConfig,
                scalingConfig: scalingConfig,
                maximumBatchingWindowInSeconds: maximumBatchingWindowInSeconds,
                parallelizationFactor: parallelizationFactor,
                destinationConfig: destinationConfig,
                maximumRecordAgeInSeconds: maximumRecordAgeInSeconds,
                bisectBatchOnFunctionError: bisectBatchOnFunctionError,
                maximumRetryAttempts: maximumRetryAttempts,
                tumblingWindowInSeconds: tumblingWindowInSeconds,
                sourceAccessConfigurations: sourceAccessConfigurations,
                functionResponseTypes: functionResponseTypes,
                amazonManagedKafkaEventSourceConfig: amazonManagedKafkaEventSourceConfig,
                selfManagedKafkaEventSourceConfig: selfManagedKafkaEventSourceConfig,
                documentDbEventSourceConfig: documentDbEventSourceConfig,
                provisionedPollerConfig: provisionedPollerConfig
            )
        )
    }

    public func deleteEventSourceMapping() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.EventSourceMappingConfiguration {
        try await self.contract.eventSourceMappings.deleteEventSourceMapping(uuid: self.uuid)
    }
}
