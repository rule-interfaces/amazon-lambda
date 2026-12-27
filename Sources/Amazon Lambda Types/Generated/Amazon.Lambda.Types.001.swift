import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLayerVersionPolicyResponse: Hashable, Sendable, JSON.Coded {
        @Named("Policy")
        public var policy: String?
        @Named("RevisionId")
        public var revisionId: String?

        public init(policy: String? = nil, revisionId: String? = nil) {
            self.policy = policy
            self.revisionId = revisionId
        }
    }
}
