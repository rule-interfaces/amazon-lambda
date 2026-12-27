#if HTTPClient
    import Amazon_Event_Stream
    import Amazon_Lambda
    import Amazon_Lambda_HTTP_Client
    import Amazon_Signature
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Amazon.Lambda Tests` {}

    extension `Amazon.Lambda Tests` {
        static let credential = Amazon.Signature.Credential(id: "AKIDEXAMPLE", secret: "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY", token: "session")

        static func message(_ event: String, _ payload: String) throws -> [Byte] {
            try Amazon.EventStream.Event.event(event, payload: bytes(payload)).message.bytes()
        }

        static func client(_ network: HTTP.Client) -> HTTP.Client {
            Amazon.Lambda.client(credential: credential, region: "eu-west-1", now: { 1_440_938_160 }, over: network)
        }

        static func streaming(_ content: [Byte]) -> Amazon.Lambda.API {
            Amazon.Lambda.API(
                over: client(
                    HTTP.Client.answered { _ in
                        .init(
                            status: .ok,
                            headers: [field("Content-Type", "application/vnd.amazon.eventstream"), field("X-Amz-Executed-Version", "3")],
                            content: content
                        )
                    }
                )
            )
        }

        @Test
        func `a streamed reply gives its status and headers before its parts, and its parts to the end`() async throws {
            let content = try Self.message("PayloadChunk", "Hel") + Self.message("PayloadChunk", "lo") + Self.message("InvokeComplete", "{\"LogResult\":\"bG9n\"}")

            let reply = try await Amazon.Lambda.Path(Self.streaming(content)).function("orders").invokeWithResponseStreamReply(.init(), .init(), bytes("{}"))
            var parts: [Amazon.Lambda.InvokeWithResponseStreamResponseEvent] = []
            for try await part in reply.body { parts.append(part) }

            #expect(reply.status == .ok)
            #expect(reply.headers.contentType == "application/vnd.amazon.eventstream")
            #expect(reply.headers.xAmzExecutedVersion == "3")
            #expect(
                parts == [
                    .payloadChunk(.init(payload: .init(bytes: bytes("Hel")))),
                    .payloadChunk(.init(payload: .init(bytes: bytes("lo")))),
                    .invokeComplete(.init(logResult: "bG9n")),
                ]
            )
        }

        @Test
        func `a stream that ends before InvokeComplete throws, after the parts that came`() async throws {
            let lambda = Amazon.Lambda.Path(Self.streaming(try Self.message("PayloadChunk", "Hel")))
            let stream = try await lambda.function("orders").invokeWithResponseStream(.init(), .init(), bytes("{}"))
            var parts = 0

            await #expect(throws: Amazon.Lambda.Failure.self) {
                for try await _ in stream { parts += 1 }
            }
            #expect(parts == 1)
        }

        @Test
        func `a call goes to its region's address, signed for that region and for Lambda`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: bytes("{}"))
            }
            let lambda = Amazon.Lambda.Path(Amazon.Lambda.API(over: Self.client(network)))

            _ = try await lambda.function("orders").configuration.getFunctionConfiguration()
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .get)
            #expect(request.target.reference == "https://lambda.eu-west-1.amazonaws.com/2015-03-31/functions/orders/configuration")
            #expect(request.headers[.init(unchecked: "x-amz-date")].first?.text == "20150830T123600Z")
            #expect(request.headers[.init(unchecked: "x-amz-security-token")].first?.text == "session")
            let authorization = try #require(request.headers[.authorization].first?.text)
            #expect(authorization.hasPrefix("AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/20150830/eu-west-1/lambda/aws4_request, "))
        }

        @Test
        func `each address of a region is the one the model's rules give`() {
            #expect(Amazon.Lambda.origin(region: "eu-west-1") == "https://lambda.eu-west-1.amazonaws.com")
        }
    }
#endif
