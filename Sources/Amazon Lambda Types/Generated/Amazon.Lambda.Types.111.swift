import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DurableExecutionJob: Hashable, Sendable, JSON.Coded {
        @Named("JobId")
        public var jobId: String
        @Named("JobStatus")
        public var jobStatus: Amazon.Lambda.DurableExecutionJob.JobStatus
        @Named("JobType")
        public let jobType: Amazon.Lambda.DurableExecutionJob.JobType
        @Named("StartTimestamp")
        public var startTimestamp: Double
        @Named("EndTimestamp")
        public var endTimestamp: Double?
        @Named("Qualifier")
        public var qualifier: String?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(jobId: String, jobStatus: Amazon.Lambda.DurableExecutionJob.JobStatus, startTimestamp: Double, endTimestamp: Double? = nil, qualifier: String? = nil, dryRun: Bool? = nil) {
            self.jobId = jobId
            self.jobStatus = jobStatus
            self.startTimestamp = startTimestamp
            self.endTimestamp = endTimestamp
            self.qualifier = qualifier
            self.dryRun = dryRun
            self.jobType = .stopDurableExecutionsByFunction
        }

        private init(
            jobId: String,
            jobStatus: Amazon.Lambda.DurableExecutionJob.JobStatus,
            jobType: Amazon.Lambda.DurableExecutionJob.JobType,
            startTimestamp: Double,
            endTimestamp: Double?,
            qualifier: String?,
            dryRun: Bool?
        ) {
            self.jobId = jobId
            self.jobStatus = jobStatus
            self.jobType = jobType
            self.startTimestamp = startTimestamp
            self.endTimestamp = endTimestamp
            self.qualifier = qualifier
            self.dryRun = dryRun
        }
    }
}

extension Amazon.Lambda.DurableExecutionJob.JobStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "CANCELLING": .cancelling
            case "CANCELLED": .cancelled
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "TIMED_OUT": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .cancelling: "CANCELLING"
        case .cancelled: "CANCELLED"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .timedOut: "TIMED_OUT"
        case .other(let value): value
        }
    }
}

extension Amazon.Lambda.DurableExecutionJob.JobType {
    public var description: String { rawValue }
}

extension Amazon.Lambda.DurableExecutionJob {
    public enum JobStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case cancelling
        case cancelled
        case completed
        case failed
        case timedOut
        case other(String)
    }
}

extension Amazon.Lambda.DurableExecutionJob {
    public enum JobType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stopDurableExecutionsByFunction = "StopDurableExecutionsByFunction"
    }
}
