public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonLambdaContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var layers: AmazonLambdaContracts.API.Layers { get }
            var functions: AmazonLambdaContracts.API.Functions { get }
            var durableExecutions: AmazonLambdaContracts.API.DurableExecutions { get }
            var capacityProviders: AmazonLambdaContracts.API.CapacityProviders { get }
            var codeSigningConfigs: AmazonLambdaContracts.API.CodeSigningConfigs { get }
            var eventSourceMappings: AmazonLambdaContracts.API.EventSourceMappings { get }
            var resourcePolicy: AmazonLambdaContracts.API.ResourcePolicy { get }
            var accountSettings: AmazonLambdaContracts.API.AccountSettings { get }
            var tags: AmazonLambdaContracts.API.Tags { get }
            var durableExecutionCallbacks: AmazonLambdaContracts.API.DurableExecutionCallbacks { get }
        }
    }
}

extension AmazonLambdaContracts.API: HTTP.Interface {}
