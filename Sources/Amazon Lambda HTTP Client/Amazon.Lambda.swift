#if HTTPClient
    public import Amazon_Lambda
    public import Amazon_Signature
    import Amazon_Signature_HTTP_Client
    public import HTTP_Client
    import IETF_RFC_3986

    extension Amazon.Lambda {
        public static var service: String { "lambda" }

        public static func client(
            credential: Amazon.Signature.Credential,
            region: String,
            now: @escaping @Sendable () -> Int,
            over client: HTTP.Client
        ) -> HTTP.Client {
            client
                .signed(by: credential, region: region, service: service, now: now)
                .origin(IETF.RFC.`3986`.URI(unchecked: Amazon.Lambda.origin(region: region)))
        }
    }
#endif
