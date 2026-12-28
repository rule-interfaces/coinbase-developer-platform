import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservedInstruction: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        @Named("programId")
        public var programId: String
        public var arguments: [Coinbase.DeveloperPlatform.ObservedArgument]
        public var instruction: String?

        public init(index: Int64, programId: String, arguments: [Coinbase.DeveloperPlatform.ObservedArgument], instruction: String? = nil) {
            self.index = index
            self.programId = programId
            self.arguments = arguments
            self.instruction = instruction
        }
    }
}
