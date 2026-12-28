import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgramIdObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.ProgramIdObservation.TypeValue
        @Named("programIds")
        public var programIds: [String]

        public init(programIds: [String]) {
            self.programIds = programIds
            self.type = .programId
        }

        private init(type: Coinbase.DeveloperPlatform.ProgramIdObservation.TypeValue, programIds: [String]) {
            self.type = type
            self.programIds = programIds
        }
    }
}

extension Coinbase.DeveloperPlatform.ProgramIdObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.ProgramIdObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programId
    }
}
