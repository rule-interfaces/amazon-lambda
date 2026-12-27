import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitStartedDetails: Hashable, Sendable, JSON.Coded {
        @Named("Duration")
        public var duration: Int32
        @Named("ScheduledEndTimestamp")
        public var scheduledEndTimestamp: Double

        public init(duration: Int32, scheduledEndTimestamp: Double) {
            self.duration = duration
            self.scheduledEndTimestamp = scheduledEndTimestamp
        }
    }
}
