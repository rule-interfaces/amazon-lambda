public import Amazon_Lambda_Types

extension Amazon.Lambda.Path {
    public struct AccountSettings: Sendable {
        package let contract: AmazonLambdaContracts.API
    }
}

extension Amazon.Lambda.Path {
    public var accountSettings: Amazon.Lambda.Path.AccountSettings { .init(contract: contract) }
}

extension Amazon.Lambda.Path.AccountSettings {
    public func getAccountSettings() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetAccountSettingsResponse { try await self.contract.accountSettings.getAccountSettings() }
}
