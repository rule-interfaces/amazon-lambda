import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("ImageConfig")
        public var imageConfig: Amazon.Lambda.ImageConfig?
        @Named("Error")
        public var error: Amazon.Lambda.ImageConfigError?

        public init(imageConfig: Amazon.Lambda.ImageConfig? = nil, error: Amazon.Lambda.ImageConfigError? = nil) {
            self.imageConfig = imageConfig
            self.error = error
        }
    }
}
