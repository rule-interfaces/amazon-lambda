import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDurableExecutionJobResponse: Hashable, Sendable, JSON.Coded {
        @Named("JobId")
        public var jobId: String
        @Named("JobStatus")
        public var jobStatus: Amazon.Lambda.GetDurableExecutionJobResponse.JobStatus
        @Named("JobType")
        public let jobType: Amazon.Lambda.GetDurableExecutionJobResponse.JobType
        @Named("StartTimestamp")
        public var startTimestamp: Double
        @Named("EndTimestamp")
        public var endTimestamp: Double?
        @Named("FailureReason")
        public var failureReason: String?
        @Named("StopDurableExecutionsByFunctionDetails")
        public var stopDurableExecutionsByFunctionDetails: Amazon.Lambda.StopDurableExecutionsByFunctionDetails?

        public init(
            jobId: String,
            jobStatus: Amazon.Lambda.GetDurableExecutionJobResponse.JobStatus,
            startTimestamp: Double,
            endTimestamp: Double? = nil,
            failureReason: String? = nil,
            stopDurableExecutionsByFunctionDetails: Amazon.Lambda.StopDurableExecutionsByFunctionDetails? = nil
        ) {
            self.jobId = jobId
            self.jobStatus = jobStatus
            self.startTimestamp = startTimestamp
            self.endTimestamp = endTimestamp
            self.failureReason = failureReason
            self.stopDurableExecutionsByFunctionDetails = stopDurableExecutionsByFunctionDetails
            self.jobType = .stopDurableExecutionsByFunction
        }

        private init(
            jobId: String,
            jobStatus: Amazon.Lambda.GetDurableExecutionJobResponse.JobStatus,
            jobType: Amazon.Lambda.GetDurableExecutionJobResponse.JobType,
            startTimestamp: Double,
            endTimestamp: Double?,
            failureReason: String?,
            stopDurableExecutionsByFunctionDetails: Amazon.Lambda.StopDurableExecutionsByFunctionDetails?
        ) {
            self.jobId = jobId
            self.jobStatus = jobStatus
            self.jobType = jobType
            self.startTimestamp = startTimestamp
            self.endTimestamp = endTimestamp
            self.failureReason = failureReason
            self.stopDurableExecutionsByFunctionDetails = stopDurableExecutionsByFunctionDetails
        }
    }
}

extension Amazon.Lambda.GetDurableExecutionJobResponse.JobStatus {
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

extension Amazon.Lambda.GetDurableExecutionJobResponse.JobType {
    public var description: String { rawValue }
}

extension Amazon.Lambda.GetDurableExecutionJobResponse {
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

extension Amazon.Lambda.GetDurableExecutionJobResponse {
    public enum JobType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stopDurableExecutionsByFunction = "StopDurableExecutionsByFunction"
    }
}
