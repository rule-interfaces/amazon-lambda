import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenancyConfig: Hashable, Sendable, JSON.Coded {
        @Named("TenantIsolationMode")
        public let tenantIsolationMode: Amazon.Lambda.TenancyConfig.TenantIsolationMode

        public init() {
            self.tenantIsolationMode = .perTenant
        }

        private init(tenantIsolationMode: Amazon.Lambda.TenancyConfig.TenantIsolationMode) {
            self.tenantIsolationMode = tenantIsolationMode
        }
    }
}

extension Amazon.Lambda.TenancyConfig.TenantIsolationMode {
    public var description: String { rawValue }
}

extension Amazon.Lambda.TenancyConfig {
    public enum TenantIsolationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case perTenant = "PER_TENANT"
    }
}
