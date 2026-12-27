import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisionedPollerConfig: Hashable, Sendable, JSON.Coded {
        @Named("MinimumPollers")
        public var minimumPollers: Int32?
        @Named("MaximumPollers")
        public var maximumPollers: Int32?
        @Named("PollerGroupName")
        public var pollerGroupName: String?

        public init(minimumPollers: Int32? = nil, maximumPollers: Int32? = nil, pollerGroupName: String? = nil) {
            self.minimumPollers = minimumPollers
            self.maximumPollers = maximumPollers
            self.pollerGroupName = pollerGroupName
        }
    }
}
