import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountSettingsResponse: Hashable, Sendable, JSON.Coded {
        @Named("AccountLimit")
        public var accountLimit: Amazon.Lambda.AccountLimit?
        @Named("AccountUsage")
        public var accountUsage: Amazon.Lambda.AccountUsage?

        public init(accountLimit: Amazon.Lambda.AccountLimit? = nil, accountUsage: Amazon.Lambda.AccountUsage? = nil) {
            self.accountLimit = accountLimit
            self.accountUsage = accountUsage
        }
    }
}
