import Amazon_Lambda
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Amazon.Lambda.API Invoke Tests` {}

extension `Amazon.Lambda.API Invoke Tests` {
    static let body = "{\"errorMessage\":\"boom\",\"errorType\":\"Error\"}"

    @Test
    func `an error of the function comes with status 200, and the caller reads X-Amz-Function-Error`() async throws {
        let lambda = Capture(
            HTTP.Router.Response(
                status: .ok,
                headers: [field("X-Amz-Function-Error", "Unhandled"), field("X-Amz-Executed-Version", "$LATEST")],
                content: bytes(Self.body)
            )
        )

        let reply = try await Amazon.Lambda.Path(lambda.api).function("orders").invokeReply(.init(), .init(), bytes("{}"))

        #expect(reply.status == .ok)
        #expect(reply.headers.xAmzFunctionError == "Unhandled")
        #expect(reply.headers.xAmzExecutedVersion == "$LATEST")
        #expect(text(reply.body) == Self.body)
    }

    @Test
    func `the payload goes and comes back as it is, in the body`() async throws {
        let lambda = Capture(HTTP.Router.Response(status: .ok, headers: [], content: bytes("[1,2]")))

        let payload = try await Amazon.Lambda.Path(lambda.api).function("orders").invoke(.init(qualifier: "live"), .init(), bytes("{\"id\":1}"))
        let request = try #require(lambda.requests.first)

        #expect(request.method == .post)
        #expect(request.target.reference == "/2015-03-31/functions/orders/invocations?Qualifier=live")
        #expect(text(request.content) == "{\"id\":1}")
        #expect(text(payload) == "[1,2]")
    }
}
