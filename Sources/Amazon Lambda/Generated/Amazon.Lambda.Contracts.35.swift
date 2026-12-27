public import Amazon_Lambda_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonLambdaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func listTags(resource: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListTagsResponse
            func tagResource(resource: String, _ request: AmazonLambdaContracts.API.Tags.Request.TagResource) async throws(Amazon.Lambda.Failure)
            func untagResource(resource: String, _ query: AmazonLambdaContracts.API.Tags.Request.UntagResourceQuery) async throws(Amazon.Lambda.Failure)
        }
    }
}

extension AmazonLambdaContracts.API.Tags: HTTP.Interface {}

extension AmazonLambdaContracts.API.Tags.ListTags: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2017-03-31/tags"
        \.resource
    }
}

extension AmazonLambdaContracts.API.Tags.TagResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2017-03-31/tags"
        \.resource
        HTTP.Body.json(AmazonLambdaContracts.API.Tags.Request.TagResource.self)
    }
}

extension AmazonLambdaContracts.API.Tags.UntagResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2017-03-31/tags"
        \.resource
        HTTP.Query.form(AmazonLambdaContracts.API.Tags.Request.UntagResourceQuery.self).minimum(1, "tagKeys") { $0.tagKeys.count }
    }
}

extension AmazonLambdaContracts.API.Tags {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagResource: Hashable, Sendable, JSON.Coded {
        @Named("Tags")
        public var tags: [String: String]

        public init(tags: [String: String]) {
            self.tags = tags
        }
    }
}

extension AmazonLambdaContracts.API.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UntagResourceQuery: Hashable, Sendable, Form.Coded {
        @Named("tagKeys")
        public var tagKeys: [String]

        public init(tagKeys: [String]) {
            self.tagKeys = tagKeys
        }
    }
}
