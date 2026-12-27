public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function {
    public struct DurableExecutionJobs: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function {
    public var durableExecutionJobs: Amazon.Lambda.Path.Function.DurableExecutionJobs { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.DurableExecutionJobs {
    public func listDurableExecutionJobs(
        qualifier: String? = nil,
        jobStatuses: [AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Request.ListDurableExecutionJobsQuery.JobStatuses]? = nil,
        jobType: String? = nil,
        dryRun: Bool? = nil,
        marker: String? = nil,
        maxItems: Int32? = nil
    ) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.ListDurableExecutionJobsResponse {
        try await self.contract.functions.durableExecutionJobs.listDurableExecutionJobs(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Request.ListDurableExecutionJobsQuery(
                qualifier: qualifier,
                jobStatuses: jobStatuses,
                jobType: jobType,
                dryRun: dryRun,
                marker: marker,
                maxItems: maxItems
            )
        )
    }
}
