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
    public struct Job: Job.Interface, Sendable {
        public protocol Interface {
            func getDurableExecutionJob(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job.Request.GetDurableExecutionJobQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetDurableExecutionJobResponse
        }
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job.GetDurableExecutionJob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2025-12-01/functions"
        \.functionName
        "durable-execution-jobs/job"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job.Request.GetDurableExecutionJobQuery.self)
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDurableExecutionJobQuery: Hashable, Sendable, Form.Coded {
        @Named("JobId")
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}
