import Amazon_Lambda
import Amazon_Lambda_Test_Support
import Testing

@Suite struct `Amazon.Lambda.API.Laws Tests` {}

extension `Amazon.Lambda.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let request = AmazonLambdaContracts.API.Functions.Configuration.Request.GetFunctionConfigurationQuery(qualifier: "live")
        let call: Amazon.Lambda.API.Call = .functions(.configuration(.getFunctionConfiguration(.init(functionName: "orders", request))))
        let lambda = Amazon.Lambda.API(sending: { (asked: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            guard asked.target.reference == "/2015-03-31/functions/orders/configuration?Qualifier=live" else {
                return HTTP.Router.Response(status: .notFound)
            }
            return HTTP.Router.Response(status: .ok, headers: [], content: "{\"FunctionName\":\"orders\"}".utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Amazon.Lambda.API.Laws.reads(call))
        let configuration = try await Amazon.Lambda.Path(lambda).function("orders").configuration.getFunctionConfiguration(qualifier: "live")
        #expect(configuration.functionName == "orders")
    }
}
