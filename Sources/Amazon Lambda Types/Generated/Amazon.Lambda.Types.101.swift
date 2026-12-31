import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventSourceMappingConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("UUID")
        public var uuid: String?
        @Named("StartingPosition")
        public var startingPosition: Amazon.Lambda.EventSourceMappingConfiguration.StartingPosition?
        @Named("StartingPositionTimestamp")
        public var startingPositionTimestamp: Double?
        @Named("BatchSize")
        public var batchSize: Int32?
        @Named("MaximumBatchingWindowInSeconds")
        public var maximumBatchingWindowInSeconds: Int32?
        @Named("ParallelizationFactor")
        public var parallelizationFactor: Int32?
        @Named("EventSourceArn")
        public var eventSourceArn: String?
        @Named("FilterCriteria")
        public var filterCriteria: Amazon.Lambda.FilterCriteria?
        @Named("FilterCriteriaError")
        public var filterCriteriaError: Amazon.Lambda.FilterCriteriaError?
        @Named("KMSKeyArn")
        public var kmsKeyArn: String?
        @Named("MetricsConfig")
        public var metricsConfig: Amazon.Lambda.EventSourceMappingMetricsConfig?
        @Named("LoggingConfig")
        public var loggingConfig: Amazon.Lambda.EventSourceMappingLoggingConfig?
        @Named("ScalingConfig")
        public var scalingConfig: Amazon.Lambda.ScalingConfig?
        @Named("FunctionArn")
        public var functionArn: String?
        @Named("LastModified")
        public var lastModified: Double?
        @Named("LastProcessingResult")
        public var lastProcessingResult: String?
        @Named("State")
        public var state: String?
        @Named("StateTransitionReason")
        public var stateTransitionReason: String?
        @Named("DestinationConfig")
        public var destinationConfig: Amazon.Lambda.DestinationConfig?
        @Named("Topics")
        public var topics: [String]?
        @Named("Queues")
        public var queues: [String]?
        @Named("SourceAccessConfigurations")
        public var sourceAccessConfigurations: [Amazon.Lambda.SourceAccessConfiguration]?
        @Named("SelfManagedEventSource")
        public var selfManagedEventSource: Amazon.Lambda.SelfManagedEventSource?
        @Named("MaximumRecordAgeInSeconds")
        public var maximumRecordAgeInSeconds: Int32?
        @Named("BisectBatchOnFunctionError")
        public var bisectBatchOnFunctionError: Bool?
        @Named("MaximumRetryAttempts")
        public var maximumRetryAttempts: Int32?
        @Named("TumblingWindowInSeconds")
        public var tumblingWindowInSeconds: Int32?
        @Named("FunctionResponseTypes")
        public var functionResponseTypes: [String]?
        @Named("AmazonManagedKafkaEventSourceConfig")
        public var amazonManagedKafkaEventSourceConfig: Amazon.Lambda.AmazonManagedKafkaEventSourceConfig?
        @Named("SelfManagedKafkaEventSourceConfig")
        public var selfManagedKafkaEventSourceConfig: Amazon.Lambda.SelfManagedKafkaEventSourceConfig?
        @Named("DocumentDBEventSourceConfig")
        public var documentDbEventSourceConfig: Amazon.Lambda.DocumentDBEventSourceConfig?
        @Named("EventSourceMappingArn")
        public var eventSourceMappingArn: String?
        @Named("ProvisionedPollerConfig")
        public var provisionedPollerConfig: Amazon.Lambda.ProvisionedPollerConfig?

        @inline(never)
        public init(
            uuid: String? = nil,
            startingPosition: Amazon.Lambda.EventSourceMappingConfiguration.StartingPosition? = nil,
            startingPositionTimestamp: Double? = nil,
            batchSize: Int32? = nil,
            maximumBatchingWindowInSeconds: Int32? = nil,
            parallelizationFactor: Int32? = nil,
            eventSourceArn: String? = nil,
            filterCriteria: Amazon.Lambda.FilterCriteria? = nil,
            filterCriteriaError: Amazon.Lambda.FilterCriteriaError? = nil,
            kmsKeyArn: String? = nil,
            metricsConfig: Amazon.Lambda.EventSourceMappingMetricsConfig? = nil,
            loggingConfig: Amazon.Lambda.EventSourceMappingLoggingConfig? = nil,
            scalingConfig: Amazon.Lambda.ScalingConfig? = nil,
            functionArn: String? = nil,
            lastModified: Double? = nil,
            lastProcessingResult: String? = nil,
            state: String? = nil,
            stateTransitionReason: String? = nil,
            destinationConfig: Amazon.Lambda.DestinationConfig? = nil,
            topics: [String]? = nil,
            queues: [String]? = nil,
            sourceAccessConfigurations: [Amazon.Lambda.SourceAccessConfiguration]? = nil,
            selfManagedEventSource: Amazon.Lambda.SelfManagedEventSource? = nil,
            maximumRecordAgeInSeconds: Int32? = nil,
            bisectBatchOnFunctionError: Bool? = nil,
            maximumRetryAttempts: Int32? = nil,
            tumblingWindowInSeconds: Int32? = nil,
            functionResponseTypes: [String]? = nil,
            amazonManagedKafkaEventSourceConfig: Amazon.Lambda.AmazonManagedKafkaEventSourceConfig? = nil,
            selfManagedKafkaEventSourceConfig: Amazon.Lambda.SelfManagedKafkaEventSourceConfig? = nil,
            documentDbEventSourceConfig: Amazon.Lambda.DocumentDBEventSourceConfig? = nil,
            eventSourceMappingArn: String? = nil,
            provisionedPollerConfig: Amazon.Lambda.ProvisionedPollerConfig? = nil
        ) {
            self.uuid = uuid
            self.startingPosition = startingPosition
            self.startingPositionTimestamp = startingPositionTimestamp
            self.batchSize = batchSize
            self.maximumBatchingWindowInSeconds = maximumBatchingWindowInSeconds
            self.parallelizationFactor = parallelizationFactor
            self.eventSourceArn = eventSourceArn
            self.filterCriteria = filterCriteria
            self.filterCriteriaError = filterCriteriaError
            self.kmsKeyArn = kmsKeyArn
            self.metricsConfig = metricsConfig
            self.loggingConfig = loggingConfig
            self.scalingConfig = scalingConfig
            self.functionArn = functionArn
            self.lastModified = lastModified
            self.lastProcessingResult = lastProcessingResult
            self.state = state
            self.stateTransitionReason = stateTransitionReason
            self.destinationConfig = destinationConfig
            self.topics = topics
            self.queues = queues
            self.sourceAccessConfigurations = sourceAccessConfigurations
            self.selfManagedEventSource = selfManagedEventSource
            self.maximumRecordAgeInSeconds = maximumRecordAgeInSeconds
            self.bisectBatchOnFunctionError = bisectBatchOnFunctionError
            self.maximumRetryAttempts = maximumRetryAttempts
            self.tumblingWindowInSeconds = tumblingWindowInSeconds
            self.functionResponseTypes = functionResponseTypes
            self.amazonManagedKafkaEventSourceConfig = amazonManagedKafkaEventSourceConfig
            self.selfManagedKafkaEventSourceConfig = selfManagedKafkaEventSourceConfig
            self.documentDbEventSourceConfig = documentDbEventSourceConfig
            self.eventSourceMappingArn = eventSourceMappingArn
            self.provisionedPollerConfig = provisionedPollerConfig
        }
    }
}

extension Amazon.Lambda.EventSourceMappingConfiguration.StartingPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRIM_HORIZON": .trimHorizon
            case "LATEST": .latest
            case "AT_TIMESTAMP": .atTimestamp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trimHorizon: "TRIM_HORIZON"
        case .latest: "LATEST"
        case .atTimestamp: "AT_TIMESTAMP"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.EventSourceMappingConfiguration {
    public enum StartingPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trimHorizon
        case latest
        case atTimestamp
        case other(String)
    }
}
