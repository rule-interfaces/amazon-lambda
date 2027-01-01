public import Amazon_Lambda_Types
public import Async_Sequence
public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonLambdaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Functions: Functions.Interface, Sendable {
        public protocol Interface {
            var provisionedConcurrency: AmazonLambdaContracts.API.Functions.ProvisionedConcurrency { get }
            var policy: AmazonLambdaContracts.API.Functions.Policy { get }
            var durableExecutionJobs: AmazonLambdaContracts.API.Functions.DurableExecutionJobs { get }
            var aliases: AmazonLambdaContracts.API.Functions.Aliases { get }
            var url: AmazonLambdaContracts.API.Functions.Url { get }
            var codeSigningConfig: AmazonLambdaContracts.API.Functions.CodeSigningConfig { get }
            var concurrency: AmazonLambdaContracts.API.Functions.Concurrency { get }
            var eventInvokeConfig: AmazonLambdaContracts.API.Functions.EventInvokeConfig { get }
            var configuration: AmazonLambdaContracts.API.Functions.Configuration { get }
            var recursionConfig: AmazonLambdaContracts.API.Functions.RecursionConfig { get }
            var functionScalingConfig: AmazonLambdaContracts.API.Functions.FunctionScalingConfig { get }
            var runtimeManagementConfig: AmazonLambdaContracts.API.Functions.RuntimeManagementConfig { get }
            var durableExecutions: AmazonLambdaContracts.API.Functions.DurableExecutions { get }
            var urls: AmazonLambdaContracts.API.Functions.Urls { get }
            var versions: AmazonLambdaContracts.API.Functions.Versions { get }
            var code: AmazonLambdaContracts.API.Functions.Code { get }
            func listFunctions(_ query: AmazonLambdaContracts.API.Functions.Request.ListFunctionsQuery) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListFunctionsResponse
            func createFunction(_ request: AmazonLambdaContracts.API.Functions.Request.CreateFunction) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionConfiguration
            func getFunction(functionName: String, _ query: AmazonLambdaContracts.API.Functions.Request.GetFunctionQuery) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetFunctionResponse
            func deleteFunction(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.Request.DeleteFunctionQuery
            ) async throws(Amazon.Lambda.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func invoke(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.Request.InvokeQuery,
                _ headers: AmazonLambdaContracts.API.Functions.Request.InvokeHeaders,
                _ request: [Byte]
            ) async throws(Amazon.Lambda.Failure) -> HTTP.Reply.Message<AmazonLambdaContracts.API.Functions.Reply.InvokeHeaders, [Byte]>
            func invokeAsync(functionName: String, _ request: [Byte]) async throws(Amazon.Lambda.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func invokeWithResponseStream(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamQuery,
                _ headers: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders,
                _ request: [Byte]
            ) async throws(Amazon.Lambda.Failure)
                -> HTTP.Reply.Message<
                    AmazonLambdaContracts.API.Functions.Reply.InvokeWithResponseStreamHeaders,
                    Async.Sequence.Witness<Amazon.Lambda.InvokeWithResponseStreamResponseEvent, Amazon.Lambda.Failure>
                >
        }
    }
}

extension AmazonLambdaContracts.API.Functions: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.ListFunctions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2015-03-31/functions"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Request.ListFunctionsQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.CreateFunction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2015-03-31/functions"
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.Request.CreateFunction.self)
    }
}

extension AmazonLambdaContracts.API.Functions.GetFunction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2015-03-31/functions"
        \.functionName
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Request.GetFunctionQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.DeleteFunction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2015-03-31/functions"
        \.functionName
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Request.DeleteFunctionQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Amazon.Lambda.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Amazon.Lambda.Failure.refusal)
    }
}

extension AmazonLambdaContracts.API.Functions.Invoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2015-03-31/functions"
        \.functionName
        "invocations"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Request.InvokeQuery.self)
        HTTP.Header.record(AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonLambdaContracts.API.Functions.Reply.InvokeHeaders>, HTTP.Reply.Octets>, Amazon.Lambda.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonLambdaContracts.API.Functions.Reply.InvokeHeaders.self), HTTP.Reply.Octets()), or: Amazon.Lambda.Failure.refusal)
    }
}

extension AmazonLambdaContracts.API.Functions.InvokeAsync: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2014-11-13/functions"
        \.functionName
        "invoke-async"
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Amazon.Lambda.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Amazon.Lambda.Failure.refusal)
    }
}

extension AmazonLambdaContracts.API.Functions.InvokeWithResponseStream: HTTP.Headed {
    public typealias Part = Amazon.Lambda.InvokeWithResponseStreamResponseEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2021-11-15/functions"
        \.functionName
        "response-streaming-invocations"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.amazon.eventstream"))
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamQuery.self)
        HTTP.Header.record(AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var stream: HTTP.Reply.Stream { .init(.messages(["PayloadChunk": .init(payload: .bytes("Payload"))]), end: .part("event", ["InvokeComplete"])) }

    public static var headers: HTTP.Header.Form<HTTP.Router.Response, AmazonLambdaContracts.API.Functions.Reply.InvokeWithResponseStreamHeaders> {
        HTTP.Header.reply(AmazonLambdaContracts.API.Functions.Reply.InvokeWithResponseStreamHeaders.self)
    }
}

extension AmazonLambdaContracts.API.Functions {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListFunctionsQuery: Hashable, Sendable, Form.Coded {
        @Named("MasterRegion")
        public var masterRegion: String?
        @Named("FunctionVersion")
        public var functionVersion: String?
        @Named("Marker")
        public var marker: String?
        @Named("MaxItems")
        public var maxItems: Int32?

        public init(masterRegion: String? = nil, functionVersion: String? = nil, marker: String? = nil, maxItems: Int32? = nil) {
            self.masterRegion = masterRegion
            self.functionVersion = functionVersion
            self.marker = marker
            self.maxItems = maxItems
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFunction: Hashable, Sendable, JSON.Coded {
        @Named("FunctionName")
        public var functionName: String
        @Named("Role")
        public var role: String
        @Named("Code")
        public var code: Amazon.Lambda.FunctionCode
        @Named("Runtime")
        public var runtime: AmazonLambdaContracts.API.Functions.Request.CreateFunction.Runtime?
        @Named("Handler")
        public var handler: String?
        @Named("Description")
        public var description: String?
        @Named("Timeout")
        public var timeout: Int32?
        @Named("MemorySize")
        public var memorySize: Int32?
        @Named("Publish")
        public var publish: Bool?
        @Named("PublishTo")
        public var publishTo: String?
        @Named("VpcConfig")
        public var vpcConfig: Amazon.Lambda.VpcConfig?
        @Named("PackageType")
        public var packageType: AmazonLambdaContracts.API.Functions.Request.CreateFunction.PackageType?
        @Named("DeadLetterConfig")
        public var deadLetterConfig: Amazon.Lambda.DeadLetterConfig?
        @Named("Environment")
        public var environment: Amazon.Lambda.Environment?
        @Named("KMSKeyArn")
        public var kmsKeyArn: String?
        @Named("TracingConfig")
        public var tracingConfig: Amazon.Lambda.TracingConfig?
        @Named("Tags")
        public var tags: [String: String]?
        @Named("Layers")
        public var layers: [String]?
        @Named("FileSystemConfigs")
        public var fileSystemConfigs: [Amazon.Lambda.FileSystemConfig]?
        @Named("CodeSigningConfigArn")
        public var codeSigningConfigArn: String?
        @Named("ImageConfig")
        public var imageConfig: Amazon.Lambda.ImageConfig?
        @Named("Architectures")
        public var architectures: [AmazonLambdaContracts.API.Functions.Request.CreateFunction.Architectures]?
        @Named("EphemeralStorage")
        public var ephemeralStorage: Amazon.Lambda.EphemeralStorage?
        @Named("SnapStart")
        public var snapStart: Amazon.Lambda.SnapStart?
        @Named("LoggingConfig")
        public var loggingConfig: Amazon.Lambda.LoggingConfig?
        @Named("TenancyConfig")
        public var tenancyConfig: Amazon.Lambda.TenancyConfig?
        @Named("CapacityProviderConfig")
        public var capacityProviderConfig: Amazon.Lambda.CapacityProviderConfig?
        @Named("DurableConfig")
        public var durableConfig: Amazon.Lambda.DurableConfig?
        @Named("RuntimeConfig")
        public var runtimeConfig: Amazon.Lambda.FunctionRuntimeConfig?
        @Named("AcceleratorConfig")
        public var acceleratorConfig: Amazon.Lambda.AcceleratorConfig?

        @inline(never)
        public init(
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
        ) {
            self.functionName = functionName
            self.role = role
            self.code = code
            self.runtime = runtime
            self.handler = handler
            self.description = description
            self.timeout = timeout
            self.memorySize = memorySize
            self.publish = publish
            self.publishTo = publishTo
            self.vpcConfig = vpcConfig
            self.packageType = packageType
            self.deadLetterConfig = deadLetterConfig
            self.environment = environment
            self.kmsKeyArn = kmsKeyArn
            self.tracingConfig = tracingConfig
            self.tags = tags
            self.layers = layers
            self.fileSystemConfigs = fileSystemConfigs
            self.codeSigningConfigArn = codeSigningConfigArn
            self.imageConfig = imageConfig
            self.architectures = architectures
            self.ephemeralStorage = ephemeralStorage
            self.snapStart = snapStart
            self.loggingConfig = loggingConfig
            self.tenancyConfig = tenancyConfig
            self.capacityProviderConfig = capacityProviderConfig
            self.durableConfig = durableConfig
            self.runtimeConfig = runtimeConfig
            self.acceleratorConfig = acceleratorConfig
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InvokeQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Request {
    public struct InvokeHeaders: Hashable, HTTP.Header.Record {
        public var xAmzInvocationType: AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values.XAmzInvocationType?
        public var xAmzLogType: AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values.XAmzLogType?
        public var xAmzClientContext: String?
        public var xAmzDurableExecutionName: String?
        public var xAmzTenantId: String?

        public init(
            xAmzInvocationType: AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values.XAmzInvocationType? = nil,
            xAmzLogType: AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values.XAmzLogType? = nil,
            xAmzClientContext: String? = nil,
            xAmzDurableExecutionName: String? = nil,
            xAmzTenantId: String? = nil
        ) {
            self.xAmzInvocationType = xAmzInvocationType
            self.xAmzLogType = xAmzLogType
            self.xAmzClientContext = xAmzClientContext
            self.xAmzDurableExecutionName = xAmzDurableExecutionName
            self.xAmzTenantId = xAmzTenantId
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InvokeWithResponseStreamQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Request {
    public struct InvokeWithResponseStreamHeaders: Hashable, HTTP.Header.Record {
        public var xAmzLogType: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values.XAmzLogType?
        public var xAmzClientContext: String?
        public var xAmzTenantId: String?
        public var xAmzInvocationType: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values.XAmzInvocationType?

        public init(
            xAmzLogType: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values.XAmzLogType? = nil,
            xAmzClientContext: String? = nil,
            xAmzTenantId: String? = nil,
            xAmzInvocationType: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values.XAmzInvocationType? = nil
        ) {
            self.xAmzLogType = xAmzLogType
            self.xAmzClientContext = xAmzClientContext
            self.xAmzTenantId = xAmzTenantId
            self.xAmzInvocationType = xAmzInvocationType
        }
    }
}

extension AmazonLambdaContracts.API.Functions {
    public enum Reply {}
}

extension AmazonLambdaContracts.API.Functions.Reply {
    public struct InvokeHeaders: Hashable, HTTP.Header.Record {
        public var xAmzFunctionError: String?
        public var xAmzLogResult: String?
        public var xAmzExecutedVersion: String?
        public var xAmzDurableExecutionArn: String?

        public init(xAmzFunctionError: String? = nil, xAmzLogResult: String? = nil, xAmzExecutedVersion: String? = nil, xAmzDurableExecutionArn: String? = nil) {
            self.xAmzFunctionError = xAmzFunctionError
            self.xAmzLogResult = xAmzLogResult
            self.xAmzExecutedVersion = xAmzExecutedVersion
            self.xAmzDurableExecutionArn = xAmzDurableExecutionArn
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Reply {
    public struct InvokeWithResponseStreamHeaders: Hashable, HTTP.Header.Record {
        public var xAmzExecutedVersion: String?
        public var contentType: String?

        public init(xAmzExecutedVersion: String? = nil, contentType: String? = nil) {
            self.xAmzExecutedVersion = xAmzExecutedVersion
            self.contentType = contentType
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Request.CreateFunction.Runtime {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nodejs": .nodejs
            case "nodejs4.3": .nodejs43
            case "nodejs6.10": .nodejs610
            case "nodejs8.10": .nodejs810
            case "nodejs10.x": .nodejs10X
            case "nodejs12.x": .nodejs12X
            case "nodejs14.x": .nodejs14X
            case "nodejs16.x": .nodejs16X
            case "nodejs18.x": .nodejs18X
            case "nodejs20.x": .nodejs20X
            case "nodejs22.x": .nodejs22X
            case "nodejs24.x": .nodejs24X
            case "java8": .java8
            case "java8.al2": .java8Al2
            case "java11": .java11
            case "java17": .java17
            case "java21": .java21
            case "java25": .java25
            case "python2.7": .python27
            case "python3.6": .python36
            case "python3.7": .python37
            case "python3.8": .python38
            case "python3.9": .python39
            case "python3.10": .python310
            case "python3.11": .python311
            case "python3.12": .python312
            case "python3.13": .python313
            case "python3.14": .python314
            case "dotnetcore1.0": .dotnetcore10
            case "dotnetcore2.0": .dotnetcore20
            case "dotnetcore2.1": .dotnetcore21
            case "dotnetcore3.1": .dotnetcore31
            case "dotnet6": .dotnet6
            case "dotnet8": .dotnet8
            case "dotnet10": .dotnet10
            case "nodejs4.3-edge": .nodejs43Edge
            case "go1.x": .go1X
            case "ruby2.5": .ruby25
            case "ruby2.7": .ruby27
            case "ruby3.2": .ruby32
            case "ruby3.3": .ruby33
            case "ruby3.4": .ruby34
            case "ruby4.0": .ruby40
            case "provided": .provided
            case "provided.al2": .providedAl2
            case "provided.al2023": .providedAl2023
            case "nodejs26.x": .nodejs26X
            case "python3.15": .python315
            case "java8.al2023": .java8Al2023
            case "java11.al2023": .java11Al2023
            case "java17.al2023": .java17Al2023
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nodejs: "nodejs"
        case .nodejs43: "nodejs4.3"
        case .nodejs610: "nodejs6.10"
        case .nodejs810: "nodejs8.10"
        case .nodejs10X: "nodejs10.x"
        case .nodejs12X: "nodejs12.x"
        case .nodejs14X: "nodejs14.x"
        case .nodejs16X: "nodejs16.x"
        case .nodejs18X: "nodejs18.x"
        case .nodejs20X: "nodejs20.x"
        case .nodejs22X: "nodejs22.x"
        case .nodejs24X: "nodejs24.x"
        case .java8: "java8"
        case .java8Al2: "java8.al2"
        case .java11: "java11"
        case .java17: "java17"
        case .java21: "java21"
        case .java25: "java25"
        case .python27: "python2.7"
        case .python36: "python3.6"
        case .python37: "python3.7"
        case .python38: "python3.8"
        case .python39: "python3.9"
        case .python310: "python3.10"
        case .python311: "python3.11"
        case .python312: "python3.12"
        case .python313: "python3.13"
        case .python314: "python3.14"
        case .dotnetcore10: "dotnetcore1.0"
        case .dotnetcore20: "dotnetcore2.0"
        case .dotnetcore21: "dotnetcore2.1"
        case .dotnetcore31: "dotnetcore3.1"
        case .dotnet6: "dotnet6"
        case .dotnet8: "dotnet8"
        case .dotnet10: "dotnet10"
        case .nodejs43Edge: "nodejs4.3-edge"
        case .go1X: "go1.x"
        case .ruby25: "ruby2.5"
        case .ruby27: "ruby2.7"
        case .ruby32: "ruby3.2"
        case .ruby33: "ruby3.3"
        case .ruby34: "ruby3.4"
        case .ruby40: "ruby4.0"
        case .provided: "provided"
        case .providedAl2: "provided.al2"
        case .providedAl2023: "provided.al2023"
        case .nodejs26X: "nodejs26.x"
        case .python315: "python3.15"
        case .java8Al2023: "java8.al2023"
        case .java11Al2023: "java11.al2023"
        case .java17Al2023: "java17.al2023"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Request.CreateFunction.PackageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Zip": .zip
            case "Image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .zip: "Zip"
        case .image: "Image"
        case .other(let value): value
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Request.CreateFunction.Architectures {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "x86_64": .x8664
            case "arm64": .arm64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .x8664: "x86_64"
        case .arm64: "arm64"
        case .other(let value): value
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Request.CreateFunction {
    public enum Runtime: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nodejs
        case nodejs43
        case nodejs610
        case nodejs810
        case nodejs10X
        case nodejs12X
        case nodejs14X
        case nodejs16X
        case nodejs18X
        case nodejs20X
        case nodejs22X
        case nodejs24X
        case java8
        case java8Al2
        case java11
        case java17
        case java21
        case java25
        case python27
        case python36
        case python37
        case python38
        case python39
        case python310
        case python311
        case python312
        case python313
        case python314
        case dotnetcore10
        case dotnetcore20
        case dotnetcore21
        case dotnetcore31
        case dotnet6
        case dotnet8
        case dotnet10
        case nodejs43Edge
        case go1X
        case ruby25
        case ruby27
        case ruby32
        case ruby33
        case ruby34
        case ruby40
        case provided
        case providedAl2
        case providedAl2023
        case nodejs26X
        case python315
        case java8Al2023
        case java11Al2023
        case java17Al2023
        case custom
        case other(String)
    }
}

extension AmazonLambdaContracts.API.Functions.Request.CreateFunction {
    public enum PackageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zip
        case image
        case other(String)
    }
}

extension AmazonLambdaContracts.API.Functions.Request.CreateFunction {
    public enum Architectures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case x8664
        case arm64
        case other(String)
    }
}

extension AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values.XAmzInvocationType {
    public var description: String { rawValue }
}

extension AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values.XAmzLogType {
    public var description: String { rawValue }
}

extension AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values {
    public enum XAmzInvocationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case event = "Event"
        case requestResponse = "RequestResponse"
        case dryRun = "DryRun"
    }
}

extension AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values {
    public enum XAmzLogType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none = "None"
        case tail = "Tail"
    }
}

extension AmazonLambdaContracts.API.Functions.Request.InvokeHeaders {
    public static var names: [String] { ["X-Amz-Invocation-Type", "X-Amz-Log-Type", "X-Amz-Client-Context", "X-Amz-Durable-Execution-Name", "X-Amz-Tenant-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            xAmzInvocationType: values.xAmzInvocationType,
            xAmzLogType: values.xAmzLogType,
            xAmzClientContext: values.xAmzClientContext,
            xAmzDurableExecutionName: values.xAmzDurableExecutionName,
            xAmzTenantId: values.xAmzTenantId
        )
    }

    public var values: Values {
        .init(xAmzInvocationType: xAmzInvocationType, xAmzLogType: xAmzLogType, xAmzClientContext: xAmzClientContext, xAmzDurableExecutionName: xAmzDurableExecutionName, xAmzTenantId: xAmzTenantId)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonLambdaContracts.API.Functions.Request.InvokeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Amz-Invocation-Type")
        public var xAmzInvocationType: AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values.XAmzInvocationType?
        @Named("X-Amz-Log-Type")
        public var xAmzLogType: AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values.XAmzLogType?
        @Named("X-Amz-Client-Context")
        public var xAmzClientContext: String?
        @Named("X-Amz-Durable-Execution-Name")
        public var xAmzDurableExecutionName: String?
        @Named("X-Amz-Tenant-Id")
        public var xAmzTenantId: String?

        public init(
            xAmzInvocationType: AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values.XAmzInvocationType? = nil,
            xAmzLogType: AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values.XAmzLogType? = nil,
            xAmzClientContext: String? = nil,
            xAmzDurableExecutionName: String? = nil,
            xAmzTenantId: String? = nil
        ) {
            self.xAmzInvocationType = xAmzInvocationType
            self.xAmzLogType = xAmzLogType
            self.xAmzClientContext = xAmzClientContext
            self.xAmzDurableExecutionName = xAmzDurableExecutionName
            self.xAmzTenantId = xAmzTenantId
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Reply.InvokeHeaders {
    public static var names: [String] { ["X-Amz-Function-Error", "X-Amz-Log-Result", "X-Amz-Executed-Version", "X-Amz-Durable-Execution-Arn"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            xAmzFunctionError: values.xAmzFunctionError,
            xAmzLogResult: values.xAmzLogResult,
            xAmzExecutedVersion: values.xAmzExecutedVersion,
            xAmzDurableExecutionArn: values.xAmzDurableExecutionArn
        )
    }

    public var values: Values { .init(xAmzFunctionError: xAmzFunctionError, xAmzLogResult: xAmzLogResult, xAmzExecutedVersion: xAmzExecutedVersion, xAmzDurableExecutionArn: xAmzDurableExecutionArn) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonLambdaContracts.API.Functions.Reply.InvokeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Amz-Function-Error")
        public var xAmzFunctionError: String?
        @Named("X-Amz-Log-Result")
        public var xAmzLogResult: String?
        @Named("X-Amz-Executed-Version")
        public var xAmzExecutedVersion: String?
        @Named("X-Amz-Durable-Execution-Arn")
        public var xAmzDurableExecutionArn: String?

        public init(xAmzFunctionError: String? = nil, xAmzLogResult: String? = nil, xAmzExecutedVersion: String? = nil, xAmzDurableExecutionArn: String? = nil) {
            self.xAmzFunctionError = xAmzFunctionError
            self.xAmzLogResult = xAmzLogResult
            self.xAmzExecutedVersion = xAmzExecutedVersion
            self.xAmzDurableExecutionArn = xAmzDurableExecutionArn
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values.XAmzLogType {
    public var description: String { rawValue }
}

extension AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values.XAmzInvocationType {
    public var description: String { rawValue }
}

extension AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values {
    public enum XAmzLogType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none = "None"
        case tail = "Tail"
    }
}

extension AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values {
    public enum XAmzInvocationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case requestResponse = "RequestResponse"
        case dryRun = "DryRun"
    }
}

extension AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders {
    public static var names: [String] { ["X-Amz-Log-Type", "X-Amz-Client-Context", "X-Amz-Tenant-Id", "X-Amz-Invocation-Type"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmzLogType: values.xAmzLogType, xAmzClientContext: values.xAmzClientContext, xAmzTenantId: values.xAmzTenantId, xAmzInvocationType: values.xAmzInvocationType)
    }

    public var values: Values { .init(xAmzLogType: xAmzLogType, xAmzClientContext: xAmzClientContext, xAmzTenantId: xAmzTenantId, xAmzInvocationType: xAmzInvocationType) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Amz-Log-Type")
        public var xAmzLogType: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values.XAmzLogType?
        @Named("X-Amz-Client-Context")
        public var xAmzClientContext: String?
        @Named("X-Amz-Tenant-Id")
        public var xAmzTenantId: String?
        @Named("X-Amz-Invocation-Type")
        public var xAmzInvocationType: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values.XAmzInvocationType?

        public init(
            xAmzLogType: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values.XAmzLogType? = nil,
            xAmzClientContext: String? = nil,
            xAmzTenantId: String? = nil,
            xAmzInvocationType: AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values.XAmzInvocationType? = nil
        ) {
            self.xAmzLogType = xAmzLogType
            self.xAmzClientContext = xAmzClientContext
            self.xAmzTenantId = xAmzTenantId
            self.xAmzInvocationType = xAmzInvocationType
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Reply.InvokeWithResponseStreamHeaders {
    public static var names: [String] { ["X-Amz-Executed-Version", "Content-Type"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmzExecutedVersion: values.xAmzExecutedVersion, contentType: values.contentType)
    }

    public var values: Values { .init(xAmzExecutedVersion: xAmzExecutedVersion, contentType: contentType) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonLambdaContracts.API.Functions.Reply.InvokeWithResponseStreamHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Amz-Executed-Version")
        public var xAmzExecutedVersion: String?
        @Named("Content-Type")
        public var contentType: String?

        public init(xAmzExecutedVersion: String? = nil, contentType: String? = nil) {
            self.xAmzExecutedVersion = xAmzExecutedVersion
            self.contentType = contentType
        }
    }
}
