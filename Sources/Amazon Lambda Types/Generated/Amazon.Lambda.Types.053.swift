import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRuntimeManagementConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("UpdateRuntimeOn")
        public var updateRuntimeOn: Amazon.Lambda.GetRuntimeManagementConfigResponse.UpdateRuntimeOn?
        @Named("FunctionArn")
        public var functionArn: String?
        @Named("RuntimeVersionArn")
        public var runtimeVersionArn: String?

        public init(updateRuntimeOn: Amazon.Lambda.GetRuntimeManagementConfigResponse.UpdateRuntimeOn? = nil, functionArn: String? = nil, runtimeVersionArn: String? = nil) {
            self.updateRuntimeOn = updateRuntimeOn
            self.functionArn = functionArn
            self.runtimeVersionArn = runtimeVersionArn
        }
    }
}

extension Amazon.Lambda.GetRuntimeManagementConfigResponse.UpdateRuntimeOn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Auto": .auto
            case "Manual": .manual
            case "FunctionUpdate": .functionUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "Auto"
        case .manual: "Manual"
        case .functionUpdate: "FunctionUpdate"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.GetRuntimeManagementConfigResponse {
    public enum UpdateRuntimeOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case functionUpdate
        case other(String)
    }
}
