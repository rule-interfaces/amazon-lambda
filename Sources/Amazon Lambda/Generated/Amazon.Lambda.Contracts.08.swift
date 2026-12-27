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

extension AmazonLambdaContracts.API.Functions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DurableExecutionJobs: DurableExecutionJobs.Interface, Sendable {
        public protocol Interface {
            var cancel: AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel { get }
            var job: AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job { get }
            func listDurableExecutionJobs(
                functionName: String,
                _ query: AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Request.ListDurableExecutionJobsQuery
            ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListDurableExecutionJobsResponse
        }
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs: HTTP.Interface {}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs.ListDurableExecutionJobs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2025-12-01/functions"
        \.functionName
        "durable-execution-jobs"
        HTTP.Query.form(AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Request.ListDurableExecutionJobsQuery.self).atLeast(1, "JobStatuses") { $0.jobStatuses?.count }
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs {
    public enum Request {}
}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListDurableExecutionJobsQuery: Hashable, Sendable, Form.Coded {
        @Named("Qualifier")
        public var qualifier: String?
        @Named("JobStatuses")
        public var jobStatuses: [AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Request.ListDurableExecutionJobsQuery.JobStatuses]?
        @Named("JobType")
        public var jobType: String?
        @Named("DryRun")
        public var dryRun: Bool?
        @Named("Marker")
        public var marker: String?
        @Named("MaxItems")
        public var maxItems: Int32?

        public init(
            qualifier: String? = nil,
            jobStatuses: [AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Request.ListDurableExecutionJobsQuery.JobStatuses]? = nil,
            jobType: String? = nil,
            dryRun: Bool? = nil,
            marker: String? = nil,
            maxItems: Int32? = nil
        ) {
            self.qualifier = qualifier
            self.jobStatuses = jobStatuses
            self.jobType = jobType
            self.dryRun = dryRun
            self.marker = marker
            self.maxItems = maxItems
        }
    }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Request.ListDurableExecutionJobsQuery.JobStatuses {
    public var description: String { rawValue }
}

extension AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Request.ListDurableExecutionJobsQuery {
    public enum JobStatuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "IN_PROGRESS"
        case cancelling = "CANCELLING"
        case cancelled = "CANCELLED"
        case completed = "COMPLETED"
        case failed = "FAILED"
        case timedOut = "TIMED_OUT"
    }
}
