import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelDurableExecutionJobResponse: Hashable, Sendable, JSON.Coded {
        @Named("JobId")
        public var jobId: String
        @Named("JobStatus")
        public var jobStatus: Amazon.Lambda.CancelDurableExecutionJobResponse.JobStatus
        @Named("JobType")
        public let jobType: Amazon.Lambda.CancelDurableExecutionJobResponse.JobType

        public init(jobId: String, jobStatus: Amazon.Lambda.CancelDurableExecutionJobResponse.JobStatus) {
            self.jobId = jobId
            self.jobStatus = jobStatus
            self.jobType = .stopDurableExecutionsByFunction
        }

        private init(jobId: String, jobStatus: Amazon.Lambda.CancelDurableExecutionJobResponse.JobStatus, jobType: Amazon.Lambda.CancelDurableExecutionJobResponse.JobType) {
            self.jobId = jobId
            self.jobStatus = jobStatus
            self.jobType = jobType
        }
    }
}

extension Amazon.Lambda.CancelDurableExecutionJobResponse.JobStatus {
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

extension Amazon.Lambda.CancelDurableExecutionJobResponse.JobType {
    public var description: String { rawValue }
}

extension Amazon.Lambda.CancelDurableExecutionJobResponse {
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

extension Amazon.Lambda.CancelDurableExecutionJobResponse {
    public enum JobType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stopDurableExecutionsByFunction = "StopDurableExecutionsByFunction"
    }
}
