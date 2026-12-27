public import Amazon_Lambda_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AmazonLambdaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountSettings: AccountSettings.Interface, Sendable {
        public protocol Interface {
            func getAccountSettings() async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetAccountSettingsResponse
        }
    }
}

extension AmazonLambdaContracts.API.AccountSettings: HTTP.Interface {}

extension AmazonLambdaContracts.API.AccountSettings.GetAccountSettings: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2016-08-19/account-settings"
    }
}
