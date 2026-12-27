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
import JSON

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func cancelDurableExecutionJob(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel.Request.CancelDurableExecutionJobQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.CancelDurableExecutionJobResponse
        }
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel.CancelDurableExecutionJob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2025-12-01/functions"
        \.functionName
        "durable-execution-jobs/cancel"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel.Request.CancelDurableExecutionJobQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelDurableExecutionJobQuery: Hashable, Sendable, Form.Coded {
        @Named("JobId")
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}
