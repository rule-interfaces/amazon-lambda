import Amazon_Lambda
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Sensitive Tests` {}

extension `Sensitive Tests` {
    static let secret = "hunter2"

    static func expectHidden(_ value: Any, _ location: SourceLocation = #_sourceLocation) {
        for text in printed(value) {
            #expect(!text.contains(secret) && !text.contains("104"), sourceLocation: location)
            #expect(text.contains("hidden"), sourceLocation: location)
        }
    }

    @Test
    func `a payload given to a function is printed by no call`() throws {
        let payload = bytes(Self.secret)

        Self.expectHidden(AmazonLambdaContracts.API.Functions.Invoke.Input(functionName: "orders", .init(), .init(), payload))
        Self.expectHidden(AmazonLambdaContracts.API.Functions.InvokeAsync.Input(functionName: "orders", payload))
        Self.expectHidden(
            AmazonLambdaContracts.API.Functions.InvokeWithResponseStream.Input(functionName: "orders", .init(), .init(), payload)
        )
        Self.expectHidden(AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackSuccess.Input(callbackId: "c", payload))
    }

    @Test
    func `the values of environment variables are printed by no reply`() async throws {
        let lambda = Capture(
            HTTP.Router.Response(status: .ok, headers: [], content: bytes("{\"FunctionName\":\"orders\",\"Environment\":{\"Variables\":{\"KEY\":\"\(Self.secret)\"}}}"))
        )

        let configuration = try await Amazon.Lambda.Path(lambda.api).function("orders").configuration.getFunctionConfiguration()

        #expect(configuration.environment?.variables?["KEY"] == Self.secret)
        Self.expectHidden(configuration)
    }

    @Test
    func `a reply that cannot be read throws a failure without its words`() async throws {
        let lambda = Capture(HTTP.Router.Response(status: .ok, headers: [], content: bytes("{\"FunctionName\":4,\"Description\":\"\(Self.secret)\"}")))
        do throws(Amazon.Lambda.Failure) {
            _ = try await Amazon.Lambda.Path(lambda.api).function("orders").configuration.getFunctionConfiguration()
            Issue.record("the reply was read")
        } catch {
            #expect(error == .unreadable)
            for text in printed(error) { #expect(!text.contains(Self.secret)) }
        }
    }
}
