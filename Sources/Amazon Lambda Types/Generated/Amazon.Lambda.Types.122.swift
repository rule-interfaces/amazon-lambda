import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LambdaManagedInstancesCapacityProviderConfig: Hashable, Sendable, JSON.Coded {
        @Named("CapacityProviderArn")
        public var capacityProviderArn: String
        @Named("PerExecutionEnvironmentMaxConcurrency")
        public var perExecutionEnvironmentMaxConcurrency: Int32?
        @Named("ExecutionEnvironmentMemoryGiBPerVCpu")
        public var executionEnvironmentMemoryGiBPerVCpu: Double?

        public init(capacityProviderArn: String, perExecutionEnvironmentMaxConcurrency: Int32? = nil, executionEnvironmentMemoryGiBPerVCpu: Double? = nil) {
            self.capacityProviderArn = capacityProviderArn
            self.perExecutionEnvironmentMaxConcurrency = perExecutionEnvironmentMaxConcurrency
            self.executionEnvironmentMemoryGiBPerVCpu = executionEnvironmentMemoryGiBPerVCpu
        }
    }
}
