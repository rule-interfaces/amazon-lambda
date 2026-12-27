import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageConfig: Hashable, Sendable, JSON.Coded {
        @Named("EntryPoint")
        public var entryPoint: [String]?
        @Named("Command")
        public var command: [String]?
        @Named("WorkingDirectory")
        public var workingDirectory: String?

        public init(entryPoint: [String]? = nil, command: [String]? = nil, workingDirectory: String? = nil) {
            self.entryPoint = entryPoint
            self.command = command
            self.workingDirectory = workingDirectory
        }
    }
}
