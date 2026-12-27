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
import JSON

extension AmazonLambdaContracts.API.CapacityProviders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FunctionVersions: FunctionVersions.Interface, Sendable {
        public protocol Interface {
            func listFunctionVersionsByCapacityProvider(
                capacityProviderName: String,
                _ query: AmazonLambdaContracts.API.CapacityProviders.FunctionVersions.Request.ListFunctionVersionsByCapacityProviderQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListFunctionVersionsByCapacityProviderResponse
        }
    }
}

extension AmazonLambdaContracts.API.CapacityProviders.FunctionVersions: HTTP.Interface {}

extension AmazonLambdaContracts.API.CapacityProviders.FunctionVersions.ListFunctionVersionsByCapacityProvider: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2025-11-30/capacity-providers"
        \.capacityProviderName
        "function-versions"
        HTTP.Query.form(AmazonLambdaContracts.API.CapacityProviders.FunctionVersions.Request.ListFunctionVersionsByCapacityProviderQuery.self)
    }
}

extension AmazonLambdaContracts.API.CapacityProviders.FunctionVersions {
    public enum Request {}
}

extension AmazonLambdaContracts.API.CapacityProviders.FunctionVersions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListFunctionVersionsByCapacityProviderQuery: Hashable, Sendable, Form.Coded {
        @Named("Marker")
        public var marker: String?
        @Named("MaxItems")
        public var maxItems: Int32?

        public init(marker: String? = nil, maxItems: Int32? = nil) {
            self.marker = marker
            self.maxItems = maxItems
        }
    }
}
