import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("FunctionName")
        public var functionName: String?
        @Named("FunctionArn")
        public var functionArn: String?
        @Named("Runtime")
        public var runtime: Amazon.Lambda.FunctionConfiguration.Runtime?
        @Named("Role")
        public var role: String?
        @Named("Handler")
        public var handler: String?
        @Named("CodeSize")
        public var codeSize: Int64?
        @Named("Description")
        public var description: String?
        @Named("Timeout")
        public var timeout: Int32?
        @Named("MemorySize")
        public var memorySize: Int32?
        @Named("LastModified")
        public var lastModified: String?
        @Named("CodeSha256")
        public var codeSha256: String?
        @Named("Version")
        public var version: String?
        @Named("VpcConfig")
        public var vpcConfig: Amazon.Lambda.VpcConfigResponse?
        @Named("DeadLetterConfig")
        public var deadLetterConfig: Amazon.Lambda.DeadLetterConfig?
        @Named("Environment")
        public var environment: Amazon.Lambda.EnvironmentResponse?
        @Named("KMSKeyArn")
        public var kmsKeyArn: String?
        @Named("TracingConfig")
        public var tracingConfig: Amazon.Lambda.TracingConfigResponse?
        @Named("MasterArn")
        public var masterArn: String?
        @Named("RevisionId")
        public var revisionId: String?
        @Named("Layers")
        public var layers: [Amazon.Lambda.Layer]?
        @Named("State")
        public var state: Amazon.Lambda.FunctionConfiguration.State?
        @Named("StateReason")
        public var stateReason: String?
        @Named("StateReasonCode")
        public var stateReasonCode: Amazon.Lambda.FunctionConfiguration.StateReasonCode?
        @Named("LastUpdateStatus")
        public var lastUpdateStatus: Amazon.Lambda.FunctionConfiguration.LastUpdateStatus?
        @Named("LastUpdateStatusReason")
        public var lastUpdateStatusReason: String?
        @Named("LastUpdateStatusReasonCode")
        public var lastUpdateStatusReasonCode: Amazon.Lambda.FunctionConfiguration.LastUpdateStatusReasonCode?
        @Named("FileSystemConfigs")
        public var fileSystemConfigs: [Amazon.Lambda.FileSystemConfig]?
        @Named("SigningProfileVersionArn")
        public var signingProfileVersionArn: String?
        @Named("SigningJobArn")
        public var signingJobArn: String?
        @Named("PackageType")
        public var packageType: Amazon.Lambda.FunctionConfiguration.PackageType?
        @Named("ImageConfigResponse")
        public var imageConfigResponse: Amazon.Lambda.ImageConfigResponse?
        @Named("Architectures")
        public var architectures: [Amazon.Lambda.FunctionConfiguration.Architectures]?
        @Named("EphemeralStorage")
        public var ephemeralStorage: Amazon.Lambda.EphemeralStorage?
        @Named("SnapStart")
        public var snapStart: Amazon.Lambda.SnapStartResponse?
        @Named("RuntimeVersionConfig")
        public var runtimeVersionConfig: Amazon.Lambda.RuntimeVersionConfig?
        @Named("LoggingConfig")
        public var loggingConfig: Amazon.Lambda.LoggingConfig?
        @Named("TenancyConfig")
        public var tenancyConfig: Amazon.Lambda.TenancyConfig?
        @Named("CapacityProviderConfig")
        public var capacityProviderConfig: Amazon.Lambda.CapacityProviderConfig?
        @Named("ConfigSha256")
        public var configSha256: String?
        @Named("DurableConfig")
        public var durableConfig: Amazon.Lambda.DurableConfig?
        @Named("RuntimeConfig")
        public var runtimeConfig: Amazon.Lambda.FunctionRuntimeConfig?
        @Named("AcceleratorConfig")
        public var acceleratorConfig: Amazon.Lambda.AcceleratorConfig?

        @inline(never)
        public init(
            functionName: String? = nil,
            functionArn: String? = nil,
            runtime: Amazon.Lambda.FunctionConfiguration.Runtime? = nil,
            role: String? = nil,
            handler: String? = nil,
            codeSize: Int64? = nil,
            description: String? = nil,
            timeout: Int32? = nil,
            memorySize: Int32? = nil,
            lastModified: String? = nil,
            codeSha256: String? = nil,
            version: String? = nil,
            vpcConfig: Amazon.Lambda.VpcConfigResponse? = nil,
            deadLetterConfig: Amazon.Lambda.DeadLetterConfig? = nil,
            environment: Amazon.Lambda.EnvironmentResponse? = nil,
            kmsKeyArn: String? = nil,
            tracingConfig: Amazon.Lambda.TracingConfigResponse? = nil,
            masterArn: String? = nil,
            revisionId: String? = nil,
            layers: [Amazon.Lambda.Layer]? = nil,
            state: Amazon.Lambda.FunctionConfiguration.State? = nil,
            stateReason: String? = nil,
            stateReasonCode: Amazon.Lambda.FunctionConfiguration.StateReasonCode? = nil,
            lastUpdateStatus: Amazon.Lambda.FunctionConfiguration.LastUpdateStatus? = nil,
            lastUpdateStatusReason: String? = nil,
            lastUpdateStatusReasonCode: Amazon.Lambda.FunctionConfiguration.LastUpdateStatusReasonCode? = nil,
            fileSystemConfigs: [Amazon.Lambda.FileSystemConfig]? = nil,
            signingProfileVersionArn: String? = nil,
            signingJobArn: String? = nil,
            packageType: Amazon.Lambda.FunctionConfiguration.PackageType? = nil,
            imageConfigResponse: Amazon.Lambda.ImageConfigResponse? = nil,
            architectures: [Amazon.Lambda.FunctionConfiguration.Architectures]? = nil,
            ephemeralStorage: Amazon.Lambda.EphemeralStorage? = nil,
            snapStart: Amazon.Lambda.SnapStartResponse? = nil,
            runtimeVersionConfig: Amazon.Lambda.RuntimeVersionConfig? = nil,
            loggingConfig: Amazon.Lambda.LoggingConfig? = nil,
            tenancyConfig: Amazon.Lambda.TenancyConfig? = nil,
            capacityProviderConfig: Amazon.Lambda.CapacityProviderConfig? = nil,
            configSha256: String? = nil,
            durableConfig: Amazon.Lambda.DurableConfig? = nil,
            runtimeConfig: Amazon.Lambda.FunctionRuntimeConfig? = nil,
            acceleratorConfig: Amazon.Lambda.AcceleratorConfig? = nil
        ) {
            self.functionName = functionName
            self.functionArn = functionArn
            self.runtime = runtime
            self.role = role
            self.handler = handler
            self.codeSize = codeSize
            self.description = description
            self.timeout = timeout
            self.memorySize = memorySize
            self.lastModified = lastModified
            self.codeSha256 = codeSha256
            self.version = version
            self.vpcConfig = vpcConfig
            self.deadLetterConfig = deadLetterConfig
            self.environment = environment
            self.kmsKeyArn = kmsKeyArn
            self.tracingConfig = tracingConfig
            self.masterArn = masterArn
            self.revisionId = revisionId
            self.layers = layers
            self.state = state
            self.stateReason = stateReason
            self.stateReasonCode = stateReasonCode
            self.lastUpdateStatus = lastUpdateStatus
            self.lastUpdateStatusReason = lastUpdateStatusReason
            self.lastUpdateStatusReasonCode = lastUpdateStatusReasonCode
            self.fileSystemConfigs = fileSystemConfigs
            self.signingProfileVersionArn = signingProfileVersionArn
            self.signingJobArn = signingJobArn
            self.packageType = packageType
            self.imageConfigResponse = imageConfigResponse
            self.architectures = architectures
            self.ephemeralStorage = ephemeralStorage
            self.snapStart = snapStart
            self.runtimeVersionConfig = runtimeVersionConfig
            self.loggingConfig = loggingConfig
            self.tenancyConfig = tenancyConfig
            self.capacityProviderConfig = capacityProviderConfig
            self.configSha256 = configSha256
            self.durableConfig = durableConfig
            self.runtimeConfig = runtimeConfig
            self.acceleratorConfig = acceleratorConfig
        }
    }
}

extension Amazon.Lambda.FunctionConfiguration.Runtime {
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

extension Amazon.Lambda.FunctionConfiguration.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Active": .active
            case "Inactive": .inactive
            case "Failed": .failed
            case "Deactivating": .deactivating
            case "Deactivated": .deactivated
            case "ActiveNonInvocable": .activeNonInvocable
            case "Deleting": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .active: "Active"
        case .inactive: "Inactive"
        case .failed: "Failed"
        case .deactivating: "Deactivating"
        case .deactivated: "Deactivated"
        case .activeNonInvocable: "ActiveNonInvocable"
        case .deleting: "Deleting"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.FunctionConfiguration.StateReasonCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Idle": .idle
            case "Creating": .creating
            case "Restoring": .restoring
            case "EniLimitExceeded": .eniLimitExceeded
            case "InsufficientRolePermissions": .insufficientRolePermissions
            case "InvalidConfiguration": .invalidConfiguration
            case "InternalError": .internalError
            case "SubnetOutOfIPAddresses": .subnetOutOfIpAddresses
            case "InvalidSubnet": .invalidSubnet
            case "InvalidSecurityGroup": .invalidSecurityGroup
            case "ImageDeleted": .imageDeleted
            case "ImageAccessDenied": .imageAccessDenied
            case "InvalidImage": .invalidImage
            case "KMSKeyAccessDenied": .kmsKeyAccessDenied
            case "KMSKeyNotFound": .kmsKeyNotFound
            case "InvalidStateKMSKey": .invalidStateKmsKey
            case "DisabledKMSKey": .disabledKmsKey
            case "EFSIOError": .efsioError
            case "EFSMountConnectivityError": .efsMountConnectivityError
            case "EFSMountFailure": .efsMountFailure
            case "EFSMountTimeout": .efsMountTimeout
            case "InvalidRuntime": .invalidRuntime
            case "InvalidZipFileException": .invalidZipFileException
            case "FunctionError": .functionError
            case "ServiceQuotaExceededException": .serviceQuotaExceededException
            case "VcpuLimitExceeded": .vcpuLimitExceeded
            case "CapacityProviderScalingLimitExceeded": .capacityProviderScalingLimitExceeded
            case "InsufficientCapacity": .insufficientCapacity
            case "EC2RequestLimitExceeded": .ec2RequestLimitExceeded
            case "FunctionError.InitTimeout": .functionErrorInitTimeout
            case "FunctionError.RuntimeInitError": .functionErrorRuntimeInitError
            case "FunctionError.ExtensionInitError": .functionErrorExtensionInitError
            case "FunctionError.InvalidEntryPoint": .functionErrorInvalidEntryPoint
            case "FunctionError.InvalidWorkingDirectory": .functionErrorInvalidWorkingDirectory
            case "FunctionError.PermissionDenied": .functionErrorPermissionDenied
            case "FunctionError.TooManyExtensions": .functionErrorTooManyExtensions
            case "FunctionError.InitResourceExhausted": .functionErrorInitResourceExhausted
            case "DisallowedByVpcEncryptionControl": .disallowedByVpcEncryptionControl
            case "DrainingDurableExecutions": .drainingDurableExecutions
            case "IncompatibleAcceleratorInstanceTypes": .incompatibleAcceleratorInstanceTypes
            case "DependencyError": .dependencyError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .idle: "Idle"
        case .creating: "Creating"
        case .restoring: "Restoring"
        case .eniLimitExceeded: "EniLimitExceeded"
        case .insufficientRolePermissions: "InsufficientRolePermissions"
        case .invalidConfiguration: "InvalidConfiguration"
        case .internalError: "InternalError"
        case .subnetOutOfIpAddresses: "SubnetOutOfIPAddresses"
        case .invalidSubnet: "InvalidSubnet"
        case .invalidSecurityGroup: "InvalidSecurityGroup"
        case .imageDeleted: "ImageDeleted"
        case .imageAccessDenied: "ImageAccessDenied"
        case .invalidImage: "InvalidImage"
        case .kmsKeyAccessDenied: "KMSKeyAccessDenied"
        case .kmsKeyNotFound: "KMSKeyNotFound"
        case .invalidStateKmsKey: "InvalidStateKMSKey"
        case .disabledKmsKey: "DisabledKMSKey"
        case .efsioError: "EFSIOError"
        case .efsMountConnectivityError: "EFSMountConnectivityError"
        case .efsMountFailure: "EFSMountFailure"
        case .efsMountTimeout: "EFSMountTimeout"
        case .invalidRuntime: "InvalidRuntime"
        case .invalidZipFileException: "InvalidZipFileException"
        case .functionError: "FunctionError"
        case .serviceQuotaExceededException: "ServiceQuotaExceededException"
        case .vcpuLimitExceeded: "VcpuLimitExceeded"
        case .capacityProviderScalingLimitExceeded: "CapacityProviderScalingLimitExceeded"
        case .insufficientCapacity: "InsufficientCapacity"
        case .ec2RequestLimitExceeded: "EC2RequestLimitExceeded"
        case .functionErrorInitTimeout: "FunctionError.InitTimeout"
        case .functionErrorRuntimeInitError: "FunctionError.RuntimeInitError"
        case .functionErrorExtensionInitError: "FunctionError.ExtensionInitError"
        case .functionErrorInvalidEntryPoint: "FunctionError.InvalidEntryPoint"
        case .functionErrorInvalidWorkingDirectory: "FunctionError.InvalidWorkingDirectory"
        case .functionErrorPermissionDenied: "FunctionError.PermissionDenied"
        case .functionErrorTooManyExtensions: "FunctionError.TooManyExtensions"
        case .functionErrorInitResourceExhausted: "FunctionError.InitResourceExhausted"
        case .disallowedByVpcEncryptionControl: "DisallowedByVpcEncryptionControl"
        case .drainingDurableExecutions: "DrainingDurableExecutions"
        case .incompatibleAcceleratorInstanceTypes: "IncompatibleAcceleratorInstanceTypes"
        case .dependencyError: "DependencyError"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.FunctionConfiguration.LastUpdateStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Successful": .successful
            case "Failed": .failed
            case "InProgress": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .successful: "Successful"
        case .failed: "Failed"
        case .inProgress: "InProgress"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.FunctionConfiguration.LastUpdateStatusReasonCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EniLimitExceeded": .eniLimitExceeded
            case "InsufficientRolePermissions": .insufficientRolePermissions
            case "InvalidConfiguration": .invalidConfiguration
            case "InternalError": .internalError
            case "SubnetOutOfIPAddresses": .subnetOutOfIpAddresses
            case "InvalidSubnet": .invalidSubnet
            case "InvalidSecurityGroup": .invalidSecurityGroup
            case "ImageDeleted": .imageDeleted
            case "ImageAccessDenied": .imageAccessDenied
            case "InvalidImage": .invalidImage
            case "KMSKeyAccessDenied": .kmsKeyAccessDenied
            case "KMSKeyNotFound": .kmsKeyNotFound
            case "InvalidStateKMSKey": .invalidStateKmsKey
            case "DisabledKMSKey": .disabledKmsKey
            case "EFSIOError": .efsioError
            case "EFSMountConnectivityError": .efsMountConnectivityError
            case "EFSMountFailure": .efsMountFailure
            case "EFSMountTimeout": .efsMountTimeout
            case "InvalidRuntime": .invalidRuntime
            case "InvalidZipFileException": .invalidZipFileException
            case "FunctionError": .functionError
            case "ServiceQuotaExceededException": .serviceQuotaExceededException
            case "VcpuLimitExceeded": .vcpuLimitExceeded
            case "CapacityProviderScalingLimitExceeded": .capacityProviderScalingLimitExceeded
            case "InsufficientCapacity": .insufficientCapacity
            case "EC2RequestLimitExceeded": .ec2RequestLimitExceeded
            case "FunctionError.InitTimeout": .functionErrorInitTimeout
            case "FunctionError.RuntimeInitError": .functionErrorRuntimeInitError
            case "FunctionError.ExtensionInitError": .functionErrorExtensionInitError
            case "FunctionError.InvalidEntryPoint": .functionErrorInvalidEntryPoint
            case "FunctionError.InvalidWorkingDirectory": .functionErrorInvalidWorkingDirectory
            case "FunctionError.PermissionDenied": .functionErrorPermissionDenied
            case "FunctionError.TooManyExtensions": .functionErrorTooManyExtensions
            case "FunctionError.InitResourceExhausted": .functionErrorInitResourceExhausted
            case "DisallowedByVpcEncryptionControl": .disallowedByVpcEncryptionControl
            case "IncompatibleAcceleratorInstanceTypes": .incompatibleAcceleratorInstanceTypes
            case "DependencyError": .dependencyError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eniLimitExceeded: "EniLimitExceeded"
        case .insufficientRolePermissions: "InsufficientRolePermissions"
        case .invalidConfiguration: "InvalidConfiguration"
        case .internalError: "InternalError"
        case .subnetOutOfIpAddresses: "SubnetOutOfIPAddresses"
        case .invalidSubnet: "InvalidSubnet"
        case .invalidSecurityGroup: "InvalidSecurityGroup"
        case .imageDeleted: "ImageDeleted"
        case .imageAccessDenied: "ImageAccessDenied"
        case .invalidImage: "InvalidImage"
        case .kmsKeyAccessDenied: "KMSKeyAccessDenied"
        case .kmsKeyNotFound: "KMSKeyNotFound"
        case .invalidStateKmsKey: "InvalidStateKMSKey"
        case .disabledKmsKey: "DisabledKMSKey"
        case .efsioError: "EFSIOError"
        case .efsMountConnectivityError: "EFSMountConnectivityError"
        case .efsMountFailure: "EFSMountFailure"
        case .efsMountTimeout: "EFSMountTimeout"
        case .invalidRuntime: "InvalidRuntime"
        case .invalidZipFileException: "InvalidZipFileException"
        case .functionError: "FunctionError"
        case .serviceQuotaExceededException: "ServiceQuotaExceededException"
        case .vcpuLimitExceeded: "VcpuLimitExceeded"
        case .capacityProviderScalingLimitExceeded: "CapacityProviderScalingLimitExceeded"
        case .insufficientCapacity: "InsufficientCapacity"
        case .ec2RequestLimitExceeded: "EC2RequestLimitExceeded"
        case .functionErrorInitTimeout: "FunctionError.InitTimeout"
        case .functionErrorRuntimeInitError: "FunctionError.RuntimeInitError"
        case .functionErrorExtensionInitError: "FunctionError.ExtensionInitError"
        case .functionErrorInvalidEntryPoint: "FunctionError.InvalidEntryPoint"
        case .functionErrorInvalidWorkingDirectory: "FunctionError.InvalidWorkingDirectory"
        case .functionErrorPermissionDenied: "FunctionError.PermissionDenied"
        case .functionErrorTooManyExtensions: "FunctionError.TooManyExtensions"
        case .functionErrorInitResourceExhausted: "FunctionError.InitResourceExhausted"
        case .disallowedByVpcEncryptionControl: "DisallowedByVpcEncryptionControl"
        case .incompatibleAcceleratorInstanceTypes: "IncompatibleAcceleratorInstanceTypes"
        case .dependencyError: "DependencyError"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.FunctionConfiguration.PackageType {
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

extension Amazon.Lambda.FunctionConfiguration.Architectures {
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

extension Amazon.Lambda.FunctionConfiguration {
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

extension Amazon.Lambda.FunctionConfiguration {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case inactive
        case failed
        case deactivating
        case deactivated
        case activeNonInvocable
        case deleting
        case other(String)
    }
}

extension Amazon.Lambda.FunctionConfiguration {
    public enum StateReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case idle
        case creating
        case restoring
        case eniLimitExceeded
        case insufficientRolePermissions
        case invalidConfiguration
        case internalError
        case subnetOutOfIpAddresses
        case invalidSubnet
        case invalidSecurityGroup
        case imageDeleted
        case imageAccessDenied
        case invalidImage
        case kmsKeyAccessDenied
        case kmsKeyNotFound
        case invalidStateKmsKey
        case disabledKmsKey
        case efsioError
        case efsMountConnectivityError
        case efsMountFailure
        case efsMountTimeout
        case invalidRuntime
        case invalidZipFileException
        case functionError
        case serviceQuotaExceededException
        case vcpuLimitExceeded
        case capacityProviderScalingLimitExceeded
        case insufficientCapacity
        case ec2RequestLimitExceeded
        case functionErrorInitTimeout
        case functionErrorRuntimeInitError
        case functionErrorExtensionInitError
        case functionErrorInvalidEntryPoint
        case functionErrorInvalidWorkingDirectory
        case functionErrorPermissionDenied
        case functionErrorTooManyExtensions
        case functionErrorInitResourceExhausted
        case disallowedByVpcEncryptionControl
        case drainingDurableExecutions
        case incompatibleAcceleratorInstanceTypes
        case dependencyError
        case other(String)
    }
}

extension Amazon.Lambda.FunctionConfiguration {
    public enum LastUpdateStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case successful
        case failed
        case inProgress
        case other(String)
    }
}

extension Amazon.Lambda.FunctionConfiguration {
    public enum LastUpdateStatusReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eniLimitExceeded
        case insufficientRolePermissions
        case invalidConfiguration
        case internalError
        case subnetOutOfIpAddresses
        case invalidSubnet
        case invalidSecurityGroup
        case imageDeleted
        case imageAccessDenied
        case invalidImage
        case kmsKeyAccessDenied
        case kmsKeyNotFound
        case invalidStateKmsKey
        case disabledKmsKey
        case efsioError
        case efsMountConnectivityError
        case efsMountFailure
        case efsMountTimeout
        case invalidRuntime
        case invalidZipFileException
        case functionError
        case serviceQuotaExceededException
        case vcpuLimitExceeded
        case capacityProviderScalingLimitExceeded
        case insufficientCapacity
        case ec2RequestLimitExceeded
        case functionErrorInitTimeout
        case functionErrorRuntimeInitError
        case functionErrorExtensionInitError
        case functionErrorInvalidEntryPoint
        case functionErrorInvalidWorkingDirectory
        case functionErrorPermissionDenied
        case functionErrorTooManyExtensions
        case functionErrorInitResourceExhausted
        case disallowedByVpcEncryptionControl
        case incompatibleAcceleratorInstanceTypes
        case dependencyError
        case other(String)
    }
}

extension Amazon.Lambda.FunctionConfiguration {
    public enum PackageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zip
        case image
        case other(String)
    }
}

extension Amazon.Lambda.FunctionConfiguration {
    public enum Architectures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case x8664
        case arm64
        case other(String)
    }
}
