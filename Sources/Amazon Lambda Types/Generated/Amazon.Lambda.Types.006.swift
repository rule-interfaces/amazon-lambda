import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishLayerVersionResponse: Hashable, Sendable, JSON.Coded {
        @Named("Content")
        public var content: Amazon.Lambda.LayerVersionContentOutput?
        @Named("LayerArn")
        public var layerArn: String?
        @Named("LayerVersionArn")
        public var layerVersionArn: String?
        @Named("Description")
        public var description: String?
        @Named("CreatedDate")
        public var createdDate: String?
        @Named("Version")
        public var version: Int64?
        @Named("CompatibleArchitectures")
        public var compatibleArchitectures: [Amazon.Lambda.PublishLayerVersionResponse.CompatibleArchitectures]?
        @Named("CompatibleRuntimes")
        public var compatibleRuntimes: [Amazon.Lambda.PublishLayerVersionResponse.CompatibleRuntimes]?
        @Named("LicenseInfo")
        public var licenseInfo: String?

        public init(
            content: Amazon.Lambda.LayerVersionContentOutput? = nil,
            layerArn: String? = nil,
            layerVersionArn: String? = nil,
            description: String? = nil,
            createdDate: String? = nil,
            version: Int64? = nil,
            compatibleArchitectures: [Amazon.Lambda.PublishLayerVersionResponse.CompatibleArchitectures]? = nil,
            compatibleRuntimes: [Amazon.Lambda.PublishLayerVersionResponse.CompatibleRuntimes]? = nil,
            licenseInfo: String? = nil
        ) {
            self.content = content
            self.layerArn = layerArn
            self.layerVersionArn = layerVersionArn
            self.description = description
            self.createdDate = createdDate
            self.version = version
            self.compatibleArchitectures = compatibleArchitectures
            self.compatibleRuntimes = compatibleRuntimes
            self.licenseInfo = licenseInfo
        }
    }
}

extension Amazon.Lambda.PublishLayerVersionResponse.CompatibleArchitectures {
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

extension Amazon.Lambda.PublishLayerVersionResponse.CompatibleRuntimes {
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

extension Amazon.Lambda.PublishLayerVersionResponse {
    public enum CompatibleArchitectures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case x8664
        case arm64
        case other(String)
    }
}

extension Amazon.Lambda.PublishLayerVersionResponse {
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
