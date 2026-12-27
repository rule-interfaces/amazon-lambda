public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function.DurableExecutionJobs {
    public struct Job: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function.DurableExecutionJobs {
    public var job: Amazon.Lambda.Path.Function.DurableExecutionJobs.Job { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.DurableExecutionJobs.Job {
    public func getDurableExecutionJob(jobId: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.GetDurableExecutionJobResponse {
        try await self.contract.functions.durableExecutionJobs.job.getDurableExecutionJob(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job.Request.GetDurableExecutionJobQuery(jobId: jobId)
        )
    }
}
