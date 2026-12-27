import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cors: Hashable, Sendable, JSON.Coded {
        @Named("AllowCredentials")
        public var allowCredentials: Bool?
        @Named("AllowHeaders")
        public var allowHeaders: [String]?
        @Named("AllowMethods")
        public var allowMethods: [String]?
        @Named("AllowOrigins")
        public var allowOrigins: [String]?
        @Named("ExposeHeaders")
        public var exposeHeaders: [String]?
        @Named("MaxAge")
        public var maxAge: Int32?

        public init(allowCredentials: Bool? = nil, allowHeaders: [String]? = nil, allowMethods: [String]? = nil, allowOrigins: [String]? = nil, exposeHeaders: [String]? = nil, maxAge: Int32? = nil) {
            self.allowCredentials = allowCredentials
            self.allowHeaders = allowHeaders
            self.allowMethods = allowMethods
            self.allowOrigins = allowOrigins
            self.exposeHeaders = exposeHeaders
            self.maxAge = maxAge
        }
    }
}
