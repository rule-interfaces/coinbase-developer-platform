import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgramIdCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.ProgramIdCriterion.TypeValue
        @Named("programIds")
        public var programIds: [String]
        public var `operator`: Coinbase.DeveloperPlatform.ProgramIdCriterion.Operator

        public init(programIds: [String], operator: Coinbase.DeveloperPlatform.ProgramIdCriterion.Operator) {
            self.programIds = programIds
            self.`operator` = `operator`
            self.type = .programId
        }

        private init(type: Coinbase.DeveloperPlatform.ProgramIdCriterion.TypeValue, programIds: [String], operator: Coinbase.DeveloperPlatform.ProgramIdCriterion.Operator) {
            self.type = type
            self.programIds = programIds
            self.`operator` = `operator`
        }
    }
}

extension Coinbase.DeveloperPlatform.ProgramIdCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.ProgramIdCriterion.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in": .`in`
            case "not in": .notIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`in`: "in"
        case .notIn: "not in"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.ProgramIdCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programId
    }
}

extension Coinbase.DeveloperPlatform.ProgramIdCriterion {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case other(String)
    }
}
