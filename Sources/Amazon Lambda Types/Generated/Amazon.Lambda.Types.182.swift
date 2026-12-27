import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitDetails: Hashable, Sendable, JSON.Coded {
        @Named("ScheduledEndTimestamp")
        public var scheduledEndTimestamp: Double?

        public init(scheduledEndTimestamp: Double? = nil) {
            self.scheduledEndTimestamp = scheduledEndTimestamp
        }
    }
}
