import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDurableExecutionJobsResponse: Hashable, Sendable, JSON.Coded {
        @Named("Jobs")
        public var jobs: [Amazon.Lambda.DurableExecutionJob]
        @Named("NextMarker")
        public var nextMarker: String?

        public init(jobs: [Amazon.Lambda.DurableExecutionJob], nextMarker: String? = nil) {
            self.jobs = jobs
            self.nextMarker = nextMarker
        }
    }
}
