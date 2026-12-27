public import Amazon_Lambda_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonLambdaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventSourceMappings: EventSourceMappings.Interface, Sendable {
        public protocol Interface {
            func listEventSourceMappings(
                _ query: AmazonLambdaContracts.API.EventSourceMappings.Request.ListEventSourceMappingsQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListEventSourceMappingsResponse
            func createEventSourceMapping(
                _ request: AmazonLambdaContracts.API.EventSourceMappings.Request.CreateEventSourceMapping
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.EventSourceMappingConfiguration
            func getEventSourceMapping(uuid: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.EventSourceMappingConfiguration
            func updateEventSourceMapping(
                uuid: String,
                _ request: AmazonLambdaContracts.API.EventSourceMappings.Request.UpdateEventSourceMapping
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.EventSourceMappingConfiguration
            func deleteEventSourceMapping(uuid: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.EventSourceMappingConfiguration
        }
    }
}

extension AmazonLambdaContracts.API.EventSourceMappings: HTTP.Interface {}

extension AmazonLambdaContracts.API.EventSourceMappings.ListEventSourceMappings: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2015-03-31/event-source-mappings"
        HTTP.Query.form(AmazonLambdaContracts.API.EventSourceMappings.Request.ListEventSourceMappingsQuery.self)
    }
}

extension AmazonLambdaContracts.API.EventSourceMappings.CreateEventSourceMapping: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2015-03-31/event-source-mappings"
        HTTP.Body.json(AmazonLambdaContracts.API.EventSourceMappings.Request.CreateEventSourceMapping.self)
    }
}

extension AmazonLambdaContracts.API.EventSourceMappings.GetEventSourceMapping: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2015-03-31/event-source-mappings"
        \.uuid
    }
}

extension AmazonLambdaContracts.API.EventSourceMappings.UpdateEventSourceMapping: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2015-03-31/event-source-mappings"
        \.uuid
        HTTP.Body.json(AmazonLambdaContracts.API.EventSourceMappings.Request.UpdateEventSourceMapping.self)
    }
}

extension AmazonLambdaContracts.API.EventSourceMappings.DeleteEventSourceMapping: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2015-03-31/event-source-mappings"
        \.uuid
    }
}

extension AmazonLambdaContracts.API.EventSourceMappings {
    public enum Request {}
}

extension AmazonLambdaContracts.API.EventSourceMappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListEventSourceMappingsQuery: Hashable, Sendable, Form.Coded {
        @Named("EventSourceArn")
        public var eventSourceArn: String?
        @Named("FunctionName")
        public var functionName: String?
        @Named("Marker")
        public var marker: String?
        @Named("MaxItems")
        public var maxItems: Int32?

        public init(eventSourceArn: String? = nil, functionName: String? = nil, marker: String? = nil, maxItems: Int32? = nil) {
            self.eventSourceArn = eventSourceArn
            self.functionName = functionName
            self.marker = marker
            self.maxItems = maxItems
        }
    }
}

extension AmazonLambdaContracts.API.EventSourceMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEventSourceMapping: Hashable, Sendable, JSON.Coded {
        @Named("FunctionName")
        public var functionName: String
        @Named("EventSourceArn")
        public var eventSourceArn: String?
        @Named("Enabled")
        public var enabled: Bool?
        @Named("BatchSize")
        public var batchSize: Int32?
        @Named("FilterCriteria")
        public var filterCriteria: Amazon.Lambda.FilterCriteria?
        @Named("KMSKeyArn")
        public var kmsKeyArn: String?
        @Named("MetricsConfig")
        public var metricsConfig: Amazon.Lambda.EventSourceMappingMetricsConfig?
        @Named("LoggingConfig")
        public var loggingConfig: Amazon.Lambda.EventSourceMappingLoggingConfig?
        @Named("ScalingConfig")
        public var scalingConfig: Amazon.Lambda.ScalingConfig?
        @Named("MaximumBatchingWindowInSeconds")
        public var maximumBatchingWindowInSeconds: Int32?
        @Named("ParallelizationFactor")
        public var parallelizationFactor: Int32?
        @Named("StartingPosition")
        public var startingPosition: AmazonLambdaContracts.API.EventSourceMappings.Request.CreateEventSourceMapping.StartingPosition?
        @Named("StartingPositionTimestamp")
        public var startingPositionTimestamp: Double?
        @Named("DestinationConfig")
        public var destinationConfig: Amazon.Lambda.DestinationConfig?
        @Named("MaximumRecordAgeInSeconds")
        public var maximumRecordAgeInSeconds: Int32?
        @Named("BisectBatchOnFunctionError")
        public var bisectBatchOnFunctionError: Bool?
        @Named("MaximumRetryAttempts")
        public var maximumRetryAttempts: Int32?
        @Named("Tags")
        public var tags: [String: String]?
        @Named("TumblingWindowInSeconds")
        public var tumblingWindowInSeconds: Int32?
        @Named("Topics")
        public var topics: [String]?
        @Named("Queues")
        public var queues: [String]?
        @Named("SourceAccessConfigurations")
        public var sourceAccessConfigurations: [Amazon.Lambda.SourceAccessConfiguration]?
        @Named("SelfManagedEventSource")
        public var selfManagedEventSource: Amazon.Lambda.SelfManagedEventSource?
        @Named("FunctionResponseTypes")
        public var functionResponseTypes: [String]?
        @Named("AmazonManagedKafkaEventSourceConfig")
        public var amazonManagedKafkaEventSourceConfig: Amazon.Lambda.AmazonManagedKafkaEventSourceConfig?
        @Named("SelfManagedKafkaEventSourceConfig")
        public var selfManagedKafkaEventSourceConfig: Amazon.Lambda.SelfManagedKafkaEventSourceConfig?
        @Named("DocumentDBEventSourceConfig")
        public var documentDbEventSourceConfig: Amazon.Lambda.DocumentDBEventSourceConfig?
        @Named("ProvisionedPollerConfig")
        public var provisionedPollerConfig: Amazon.Lambda.ProvisionedPollerConfig?

        public init(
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
        ) {
            self.functionName = functionName
            self.eventSourceArn = eventSourceArn
            self.enabled = enabled
            self.batchSize = batchSize
            self.filterCriteria = filterCriteria
            self.kmsKeyArn = kmsKeyArn
            self.metricsConfig = metricsConfig
            self.loggingConfig = loggingConfig
            self.scalingConfig = scalingConfig
            self.maximumBatchingWindowInSeconds = maximumBatchingWindowInSeconds
            self.parallelizationFactor = parallelizationFactor
            self.startingPosition = startingPosition
            self.startingPositionTimestamp = startingPositionTimestamp
            self.destinationConfig = destinationConfig
            self.maximumRecordAgeInSeconds = maximumRecordAgeInSeconds
            self.bisectBatchOnFunctionError = bisectBatchOnFunctionError
            self.maximumRetryAttempts = maximumRetryAttempts
            self.tags = tags
            self.tumblingWindowInSeconds = tumblingWindowInSeconds
            self.topics = topics
            self.queues = queues
            self.sourceAccessConfigurations = sourceAccessConfigurations
            self.selfManagedEventSource = selfManagedEventSource
            self.functionResponseTypes = functionResponseTypes
            self.amazonManagedKafkaEventSourceConfig = amazonManagedKafkaEventSourceConfig
            self.selfManagedKafkaEventSourceConfig = selfManagedKafkaEventSourceConfig
            self.documentDbEventSourceConfig = documentDbEventSourceConfig
            self.provisionedPollerConfig = provisionedPollerConfig
        }
    }
}

extension AmazonLambdaContracts.API.EventSourceMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEventSourceMapping: Hashable, Sendable, JSON.Coded {
        @Named("FunctionName")
        public var functionName: String?
        @Named("Enabled")
        public var enabled: Bool?
        @Named("BatchSize")
        public var batchSize: Int32?
        @Named("FilterCriteria")
        public var filterCriteria: Amazon.Lambda.FilterCriteria?
        @Named("KMSKeyArn")
        public var kmsKeyArn: String?
        @Named("MetricsConfig")
        public var metricsConfig: Amazon.Lambda.EventSourceMappingMetricsConfig?
        @Named("LoggingConfig")
        public var loggingConfig: Amazon.Lambda.EventSourceMappingLoggingConfig?
        @Named("ScalingConfig")
        public var scalingConfig: Amazon.Lambda.ScalingConfig?
        @Named("MaximumBatchingWindowInSeconds")
        public var maximumBatchingWindowInSeconds: Int32?
        @Named("ParallelizationFactor")
        public var parallelizationFactor: Int32?
        @Named("DestinationConfig")
        public var destinationConfig: Amazon.Lambda.DestinationConfig?
        @Named("MaximumRecordAgeInSeconds")
        public var maximumRecordAgeInSeconds: Int32?
        @Named("BisectBatchOnFunctionError")
        public var bisectBatchOnFunctionError: Bool?
        @Named("MaximumRetryAttempts")
        public var maximumRetryAttempts: Int32?
        @Named("TumblingWindowInSeconds")
        public var tumblingWindowInSeconds: Int32?
        @Named("SourceAccessConfigurations")
        public var sourceAccessConfigurations: [Amazon.Lambda.SourceAccessConfiguration]?
        @Named("FunctionResponseTypes")
        public var functionResponseTypes: [String]?
        @Named("AmazonManagedKafkaEventSourceConfig")
        public var amazonManagedKafkaEventSourceConfig: Amazon.Lambda.AmazonManagedKafkaEventSourceConfig?
        @Named("SelfManagedKafkaEventSourceConfig")
        public var selfManagedKafkaEventSourceConfig: Amazon.Lambda.SelfManagedKafkaEventSourceConfig?
        @Named("DocumentDBEventSourceConfig")
        public var documentDbEventSourceConfig: Amazon.Lambda.DocumentDBEventSourceConfig?
        @Named("ProvisionedPollerConfig")
        public var provisionedPollerConfig: Amazon.Lambda.ProvisionedPollerConfig?

        public init(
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
        ) {
            self.functionName = functionName
            self.enabled = enabled
            self.batchSize = batchSize
            self.filterCriteria = filterCriteria
            self.kmsKeyArn = kmsKeyArn
            self.metricsConfig = metricsConfig
            self.loggingConfig = loggingConfig
            self.scalingConfig = scalingConfig
            self.maximumBatchingWindowInSeconds = maximumBatchingWindowInSeconds
            self.parallelizationFactor = parallelizationFactor
            self.destinationConfig = destinationConfig
            self.maximumRecordAgeInSeconds = maximumRecordAgeInSeconds
            self.bisectBatchOnFunctionError = bisectBatchOnFunctionError
            self.maximumRetryAttempts = maximumRetryAttempts
            self.tumblingWindowInSeconds = tumblingWindowInSeconds
            self.sourceAccessConfigurations = sourceAccessConfigurations
            self.functionResponseTypes = functionResponseTypes
            self.amazonManagedKafkaEventSourceConfig = amazonManagedKafkaEventSourceConfig
            self.selfManagedKafkaEventSourceConfig = selfManagedKafkaEventSourceConfig
            self.documentDbEventSourceConfig = documentDbEventSourceConfig
            self.provisionedPollerConfig = provisionedPollerConfig
        }
    }
}

extension AmazonLambdaContracts.API.EventSourceMappings.Request.CreateEventSourceMapping.StartingPosition {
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

extension AmazonLambdaContracts.API.EventSourceMappings.Request.CreateEventSourceMapping {
    public enum StartingPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trimHorizon
        case latest
        case atTimestamp
        case other(String)
    }
}
