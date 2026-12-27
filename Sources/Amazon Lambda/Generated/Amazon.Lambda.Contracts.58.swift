public import Amazon_Lambda_Types

extension Amazon.Lambda.Path.Function.DurableExecutionJobs {
    public struct Cancel: Sendable {
        package let contract: AmazonLambdaContracts.API
        package let functionName: String
    }
}

extension Amazon.Lambda.Path.Function.DurableExecutionJobs {
    public var cancel: Amazon.Lambda.Path.Function.DurableExecutionJobs.Cancel { .init(contract: contract, functionName: functionName) }
}

extension Amazon.Lambda.Path.Function.DurableExecutionJobs.Cancel {
    public func cancelDurableExecutionJob(jobId: String) async throws(Amazon.Lambda.Failure) -> Amazon.Lambda.CancelDurableExecutionJobResponse {
        try await self.contract.functions.durableExecutionJobs.cancel.cancelDurableExecutionJob(
            functionName: self.functionName,
            AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel.Request.CancelDurableExecutionJobQuery(jobId: jobId)
        )
    }
}
