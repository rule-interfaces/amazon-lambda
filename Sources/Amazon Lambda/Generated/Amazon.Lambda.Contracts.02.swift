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

extension AmazonLambdaContracts.API.Layers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var policy: AmazonLambdaContracts.API.Layers.Versions.Policy { get }
            func getLayerVersion(layerName: String, versionNumber: Int64) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetLayerVersionResponse
            func deleteLayerVersion(layerName: String, versionNumber: Int64) async throws(Amazon.Lambda.Failure)
            func listLayerVersions(
                layerName: String,
                _ query: AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListLayerVersionsResponse
            func publishLayerVersion(
                layerName: String,
                _ request: AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.PublishLayerVersionResponse
        }
    }
}

extension AmazonLambdaContracts.API.Layers.Versions: HTTP.Interface {}

extension AmazonLambdaContracts.API.Layers.Versions.GetLayerVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2018-10-31/layers"
        \.layerName
        "versions"
        \.versionNumber
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.DeleteLayerVersion: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2018-10-31/layers"
        \.layerName
        "versions"
        \.versionNumber
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.ListLayerVersions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2018-10-31/layers"
        \.layerName
        "versions"
        HTTP.Query.form(AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery.self)
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.PublishLayerVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2018-10-31/layers"
        \.layerName
        "versions"
        HTTP.Body.json(AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion.self)
    }
}

extension AmazonLambdaContracts.API.Layers.Versions {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Layers.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListLayerVersionsQuery: Hashable, Sendable, Form.Coded {
        @Named("CompatibleArchitecture")
        public var compatibleArchitecture: AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery.CompatibleArchitecture?
        @Named("CompatibleRuntime")
        public var compatibleRuntime: AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery.CompatibleRuntime?
        @Named("Marker")
        public var marker: String?
        @Named("MaxItems")
        public var maxItems: Int32?

        public init(
            compatibleArchitecture: AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery.CompatibleArchitecture? = nil,
            compatibleRuntime: AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery.CompatibleRuntime? = nil,
            marker: String? = nil,
            maxItems: Int32? = nil
        ) {
            self.compatibleArchitecture = compatibleArchitecture
            self.compatibleRuntime = compatibleRuntime
            self.marker = marker
            self.maxItems = maxItems
        }
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishLayerVersion: Hashable, Sendable, JSON.Coded {
        @Named("Content")
        public var content: Amazon.Lambda.LayerVersionContentInput
        @Named("Description")
        public var description: String?
        @Named("CompatibleArchitectures")
        public var compatibleArchitectures: [AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion.CompatibleArchitectures]?
        @Named("CompatibleRuntimes")
        public var compatibleRuntimes: [AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion.CompatibleRuntimes]?
        @Named("LicenseInfo")
        public var licenseInfo: String?

        public init(
            content: Amazon.Lambda.LayerVersionContentInput,
            description: String? = nil,
            compatibleArchitectures: [AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion.CompatibleArchitectures]? = nil,
            compatibleRuntimes: [AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion.CompatibleRuntimes]? = nil,
            licenseInfo: String? = nil
        ) {
            self.content = content
            self.description = description
            self.compatibleArchitectures = compatibleArchitectures
            self.compatibleRuntimes = compatibleRuntimes
            self.licenseInfo = licenseInfo
        }
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery.CompatibleArchitecture {
    public var description: String { rawValue }
}

extension AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery.CompatibleRuntime {
    public var description: String { rawValue }
}

extension AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery {
    public enum CompatibleArchitecture: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case x8664 = "x86_64"
        case arm64
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery {
    public enum CompatibleRuntime: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nodejs
        case nodejs43 = "nodejs4.3"
        case nodejs610 = "nodejs6.10"
        case nodejs810 = "nodejs8.10"
        case nodejs10X = "nodejs10.x"
        case nodejs12X = "nodejs12.x"
        case nodejs14X = "nodejs14.x"
        case nodejs16X = "nodejs16.x"
        case nodejs18X = "nodejs18.x"
        case nodejs20X = "nodejs20.x"
        case nodejs22X = "nodejs22.x"
        case nodejs24X = "nodejs24.x"
        case java8
        case java8Al2 = "java8.al2"
        case java11
        case java17
        case java21
        case java25
        case python27 = "python2.7"
        case python36 = "python3.6"
        case python37 = "python3.7"
        case python38 = "python3.8"
        case python39 = "python3.9"
        case python310 = "python3.10"
        case python311 = "python3.11"
        case python312 = "python3.12"
        case python313 = "python3.13"
        case python314 = "python3.14"
        case dotnetcore10 = "dotnetcore1.0"
        case dotnetcore20 = "dotnetcore2.0"
        case dotnetcore21 = "dotnetcore2.1"
        case dotnetcore31 = "dotnetcore3.1"
        case dotnet6
        case dotnet8
        case dotnet10
        case nodejs43Edge = "nodejs4.3-edge"
        case go1X = "go1.x"
        case ruby25 = "ruby2.5"
        case ruby27 = "ruby2.7"
        case ruby32 = "ruby3.2"
        case ruby33 = "ruby3.3"
        case ruby34 = "ruby3.4"
        case ruby40 = "ruby4.0"
        case provided
        case providedAl2 = "provided.al2"
        case providedAl2023 = "provided.al2023"
        case nodejs26X = "nodejs26.x"
        case python315 = "python3.15"
        case java8Al2023 = "java8.al2023"
        case java11Al2023 = "java11.al2023"
        case java17Al2023 = "java17.al2023"
        case custom
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion.CompatibleArchitectures {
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

extension AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion.CompatibleRuntimes {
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

extension AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion {
    public enum CompatibleArchitectures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case x8664
        case arm64
        case other(String)
    }
}

extension AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion {
    public enum CompatibleRuntimes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
