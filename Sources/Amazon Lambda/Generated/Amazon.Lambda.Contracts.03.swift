public import Amazon_Lambda_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonLambdaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Layers: Layers.Interface, Sendable {
        public protocol Interface {
            var versions: AmazonLambdaContracts.API.Layers.Versions { get }
            func getLayerVersionByArn(_ query: AmazonLambdaContracts.API.Layers.Request.GetLayerVersionByArnQuery) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetLayerVersionResponse
            func listLayers(_ query: AmazonLambdaContracts.API.Layers.Request.ListLayersQuery) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListLayersResponse
            func createLayer(_ request: AmazonLambdaContracts.API.Layers.Request.CreateLayer) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.CreateLayerResponse
            func getLayer(layerName: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetLayerResponse
            func updateLayer(layerName: String, _ request: AmazonLambdaContracts.API.Layers.Request.UpdateLayer) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.UpdateLayerResponse
            func deleteLayer(layerName: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.DeleteLayerResponse
        }
    }
}

extension AmazonLambdaContracts.API.Layers: HTTP.Interface {}

extension AmazonLambdaContracts.API.Layers.GetLayerVersionByArn: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2018-10-31/layers"
        HTTP.Query.Pair("find", "LayerVersion")
        HTTP.Query.form(AmazonLambdaContracts.API.Layers.Request.GetLayerVersionByArnQuery.self)
    }
}

extension AmazonLambdaContracts.API.Layers.ListLayers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2018-10-31/layers"
        HTTP.Query.form(AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.self).minimum(1, "States") { $0.states?.count }
    }
}

extension AmazonLambdaContracts.API.Layers.CreateLayer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2018-10-31/layers"
        HTTP.Body.json(AmazonLambdaContracts.API.Layers.Request.CreateLayer.self)
    }
}

extension AmazonLambdaContracts.API.Layers.GetLayer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2018-10-31/layers"
        \.layerName
    }
}

extension AmazonLambdaContracts.API.Layers.UpdateLayer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2018-10-31/layers"
        \.layerName
        HTTP.Body.json(AmazonLambdaContracts.API.Layers.Request.UpdateLayer.self)
    }
}

extension AmazonLambdaContracts.API.Layers.DeleteLayer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2018-10-31/layers"
        \.layerName
    }
}

extension AmazonLambdaContracts.API.Layers {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Layers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetLayerVersionByArnQuery: Hashable, Sendable, Form.Coded {
        @Named("Arn")
        public var arn: String

        public init(arn: String) {
            self.arn = arn
        }
    }
}

extension AmazonLambdaContracts.API.Layers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListLayersQuery: Hashable, Sendable, Form.Coded {
        @Named("CompatibleArchitecture")
        public var compatibleArchitecture: AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.CompatibleArchitecture?
        @Named("CompatibleRuntime")
        public var compatibleRuntime: AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.CompatibleRuntime?
        @Named("Marker")
        public var marker: String?
        @Named("MaxItems")
        public var maxItems: Int32?
        @Named("States")
        public var states: [AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.States]?

        public init(
            compatibleArchitecture: AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.CompatibleArchitecture? = nil,
            compatibleRuntime: AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.CompatibleRuntime? = nil,
            marker: String? = nil,
            maxItems: Int32? = nil,
            states: [AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.States]? = nil
        ) {
            self.compatibleArchitecture = compatibleArchitecture
            self.compatibleRuntime = compatibleRuntime
            self.marker = marker
            self.maxItems = maxItems
            self.states = states
        }
    }
}

extension AmazonLambdaContracts.API.Layers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLayer: Hashable, Sendable, JSON.Coded {
        @Named("LayerName")
        public var layerName: String
        @Named("Description")
        public var description: String?
        @Named("Tags")
        public var tags: [String: String]?

        public init(layerName: String, description: String? = nil, tags: [String: String]? = nil) {
            self.layerName = layerName
            self.description = description
            self.tags = tags
        }
    }
}

extension AmazonLambdaContracts.API.Layers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLayer: Hashable, Sendable, JSON.Coded {
        @Named("Description")
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
        }
    }
}

extension AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.CompatibleArchitecture {
    public var description: String { rawValue }
}

extension AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.CompatibleRuntime {
    public var description: String { rawValue }
}

extension AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.States {
    public var description: String { rawValue }
}

extension AmazonLambdaContracts.API.Layers.Request.ListLayersQuery {
    public enum CompatibleArchitecture: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case x8664 = "x86_64"
        case arm64
    }
}

extension AmazonLambdaContracts.API.Layers.Request.ListLayersQuery {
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

extension AmazonLambdaContracts.API.Layers.Request.ListLayersQuery {
    public enum States: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none = "None"
        case active = "Active"
        case deleting = "Deleting"
        case failed = "Failed"
        case pending = "Pending"
    }
}
