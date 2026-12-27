public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct EventSourceMappings: Sendable {
        package let contract: AmazonLambdaContracts.API
    }
}

extension Amazon.Lambda.Path {
    public var eventSourceMappings: Amazon.Lambda.Path.EventSourceMappings { .init(contract: contract) }
}

extension Amazon.Lambda.Path.EventSourceMappings {
    public func listEventSourceMappings(
        eventSourceArn: String? = nil,
        functionName: String? = nil,
        marker: String? = nil,
        maxItems: Int32? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListEventSourceMappingsResponse {
        try await self.contract.eventSourceMappings.listEventSourceMappings(
            AmazonLambdaContracts.API.EventSourceMappings.Request.ListEventSourceMappingsQuery(eventSourceArn: eventSourceArn, functionName: functionName, marker: marker, maxItems: maxItems)
        )
    }

    public func createEventSourceMapping(
        functionName: String,
        eventSourceArn: String? = nil,
        enabled: Bool? = nil,
        batchSize: Int32? = nil,
        filterCriteria: Amazon.Lambda.FilterCriteria? = nil,
        kmsKeyArn: String? = nil,
        metricsConfig: Amazon.Lambda.EventSourceMappingMetricsConfig? = nil,
        loggingConfig: Amazon.Lambda.EventSourceMappingLoggingConfig? = nil,
        scalingConfig: Amazon.Lambda.ScalingConfig? = nil,
        maximumBatchingWindowInSeconds: Int32? = nil,
        parallelizationFactor: Int32? = nil,
        startingPosition: AmazonLambdaContracts.API.EventSourceMappings.Request.CreateEventSourceMapping.StartingPosition? = nil,
        startingPositionTimestamp: Double? = nil,
        destinationConfig: Amazon.Lambda.DestinationConfig? = nil,
        maximumRecordAgeInSeconds: Int32? = nil,
        bisectBatchOnFunctionError: Bool? = nil,
        maximumRetryAttempts: Int32? = nil,
        tags: [String: String]? = nil,
        tumblingWindowInSeconds: Int32? = nil,
        topics: [String]? = nil,
        queues: [String]? = nil,
        sourceAccessConfigurations: [Amazon.Lambda.SourceAccessConfiguration]? = nil,
        selfManagedEventSource: Amazon.Lambda.SelfManagedEventSource? = nil,
        functionResponseTypes: [String]? = nil,
        amazonManagedKafkaEventSourceConfig: Amazon.Lambda.AmazonManagedKafkaEventSourceConfig? = nil,
        selfManagedKafkaEventSourceConfig: Amazon.Lambda.SelfManagedKafkaEventSourceConfig? = nil,
        documentDbEventSourceConfig: Amazon.Lambda.DocumentDBEventSourceConfig? = nil,
        provisionedPollerConfig: Amazon.Lambda.ProvisionedPollerConfig? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.EventSourceMappingConfiguration {
        try await self.contract.eventSourceMappings.createEventSourceMapping(
            AmazonLambdaContracts.API.EventSourceMappings.Request.CreateEventSourceMapping(
                functionName: functionName,
                eventSourceArn: eventSourceArn,
                enabled: enabled,
                batchSize: batchSize,
                filterCriteria: filterCriteria,
                kmsKeyArn: kmsKeyArn,
                metricsConfig: metricsConfig,
                loggingConfig: loggingConfig,
                scalingConfig: scalingConfig,
                maximumBatchingWindowInSeconds: maximumBatchingWindowInSeconds,
                parallelizationFactor: parallelizationFactor,
                startingPosition: startingPosition,
                startingPositionTimestamp: startingPositionTimestamp,
                destinationConfig: destinationConfig,
                maximumRecordAgeInSeconds: maximumRecordAgeInSeconds,
                bisectBatchOnFunctionError: bisectBatchOnFunctionError,
                maximumRetryAttempts: maximumRetryAttempts,
                tags: tags,
                tumblingWindowInSeconds: tumblingWindowInSeconds,
                topics: topics,
                queues: queues,
                sourceAccessConfigurations: sourceAccessConfigurations,
                selfManagedEventSource: selfManagedEventSource,
                functionResponseTypes: functionResponseTypes,
                amazonManagedKafkaEventSourceConfig: amazonManagedKafkaEventSourceConfig,
                selfManagedKafkaEventSourceConfig: selfManagedKafkaEventSourceConfig,
                documentDbEventSourceConfig: documentDbEventSourceConfig,
                provisionedPollerConfig: provisionedPollerConfig
            )
        )
    }
}
