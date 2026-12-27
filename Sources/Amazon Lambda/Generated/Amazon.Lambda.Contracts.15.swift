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

extension AmazonLambdaContracts.API.Functions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func getFunctionConfiguration(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.Configuration.Request.GetFunctionConfigurationQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionConfiguration
            func updateFunctionConfiguration(
                functionName: String,
                _ request: AmazonLambdaContracts.API.Functions.Configuration.Request.UpdateFunctionConfiguration
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.FunctionConfiguration
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Configuration: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.Configuration.GetFunctionConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2015-03-31/functions"
        \.functionName
        "configuration"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.Configuration.Request.GetFunctionConfigurationQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Configuration.UpdateFunctionConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2015-03-31/functions"
        \.functionName
        "configuration"
        HTTP.Body.json(AmazonLambdaContracts.API.Functions.Configuration.Request.UpdateFunctionConfiguration.self)
    }
}

extension AmazonLambdaContracts.API.Functions.Configuration {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.Configuration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFunctionConfigurationQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?

        public init(qualifier: String? = nil) {
            self.qualifier = qualifier
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFunctionConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("Role")
        public var role: String?
        @Named("Handler")
        public var handler: String?
        @Named("Description")
        public var description: String?
        @Named("Timeout")
        public var timeout: Int32?
        @Named("MemorySize")
        public var memorySize: Int32?
        @Named("VpcConfig")
        public var vpcConfig: Amazon.Lambda.VpcConfig?
        @Named("Environment")
        public var environment: Amazon.Lambda.Environment?
        @Named("Runtime")
        public var runtime: AmazonLambdaContracts.API.Functions.Configuration.Request.UpdateFunctionConfiguration.Runtime?
        @Named("DeadLetterConfig")
        public var deadLetterConfig: Amazon.Lambda.DeadLetterConfig?
        @Named("KMSKeyArn")
        public var kmsKeyArn: String?
        @Named("TracingConfig")
        public var tracingConfig: Amazon.Lambda.TracingConfig?
        @Named("RevisionId")
        public var revisionId: String?
        @Named("Layers")
        public var layers: [String]?
        @Named("FileSystemConfigs")
        public var fileSystemConfigs: [Amazon.Lambda.FileSystemConfig]?
        @Named("ImageConfig")
        public var imageConfig: Amazon.Lambda.ImageConfig?
        @Named("EphemeralStorage")
        public var ephemeralStorage: Amazon.Lambda.EphemeralStorage?
        @Named("SnapStart")
        public var snapStart: Amazon.Lambda.SnapStart?
        @Named("LoggingConfig")
        public var loggingConfig: Amazon.Lambda.LoggingConfig?
        @Named("CapacityProviderConfig")
        public var capacityProviderConfig: Amazon.Lambda.CapacityProviderConfig?
        @Named("DurableConfig")
        public var durableConfig: Amazon.Lambda.DurableConfig?
        @Named("RuntimeConfig")
        public var runtimeConfig: Amazon.Lambda.FunctionRuntimeConfig?
        @Named("AcceleratorConfig")
        public var acceleratorConfig: Amazon.Lambda.AcceleratorConfig?

        public init(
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
        ) {
            self.role = role
            self.handler = handler
            self.description = description
            self.timeout = timeout
            self.memorySize = memorySize
            self.vpcConfig = vpcConfig
            self.environment = environment
            self.runtime = runtime
            self.deadLetterConfig = deadLetterConfig
            self.kmsKeyArn = kmsKeyArn
            self.tracingConfig = tracingConfig
            self.revisionId = revisionId
            self.layers = layers
            self.fileSystemConfigs = fileSystemConfigs
            self.imageConfig = imageConfig
            self.ephemeralStorage = ephemeralStorage
            self.snapStart = snapStart
            self.loggingConfig = loggingConfig
            self.capacityProviderConfig = capacityProviderConfig
            self.durableConfig = durableConfig
            self.runtimeConfig = runtimeConfig
            self.acceleratorConfig = acceleratorConfig
        }
    }
}

extension AmazonLambdaContracts.API.Functions.Configuration.Request.UpdateFunctionConfiguration.Runtime {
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

extension AmazonLambdaContracts.API.Functions.Configuration.Request.UpdateFunctionConfiguration {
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
