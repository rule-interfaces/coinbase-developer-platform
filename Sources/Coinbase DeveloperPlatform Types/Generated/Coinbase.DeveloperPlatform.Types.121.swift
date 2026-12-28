public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolDataObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SolDataObservation.TypeValue
        public var instructions: [Coinbase.DeveloperPlatform.ObservedInstruction]
        public var truncated: Bool

        public init(instructions: [Coinbase.DeveloperPlatform.ObservedInstruction], truncated: Bool) {
            self.instructions = instructions
            self.truncated = truncated
            self.type = .solData
        }

        private init(type: Coinbase.DeveloperPlatform.SolDataObservation.TypeValue, instructions: [Coinbase.DeveloperPlatform.ObservedInstruction], truncated: Bool) {
            self.type = type
            self.instructions = instructions
            self.truncated = truncated
        }
    }
}

extension Coinbase.DeveloperPlatform.SolDataObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SolDataObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case solData
    }
}
