public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolDataCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SolDataCriterion.TypeValue
        public var idls: [Coinbase.DeveloperPlatform.SolDataCriterion.Idls]
        public var conditions: [Coinbase.DeveloperPlatform.SolDataCondition]

        public init(idls: [Coinbase.DeveloperPlatform.SolDataCriterion.Idls], conditions: [Coinbase.DeveloperPlatform.SolDataCondition]) {
            self.idls = idls
            self.conditions = conditions
            self.type = .solData
        }

        private init(type: Coinbase.DeveloperPlatform.SolDataCriterion.TypeValue, idls: [Coinbase.DeveloperPlatform.SolDataCriterion.Idls], conditions: [Coinbase.DeveloperPlatform.SolDataCondition]) {
            self.type = type
            self.idls = idls
            self.conditions = conditions
        }
    }
}

extension Coinbase.DeveloperPlatform.SolDataCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SolDataCriterion.Idls.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SystemProgram": .systemProgram
            case "TokenProgram": .tokenProgram
            case "AssociatedTokenProgram": .associatedTokenProgram
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .systemProgram: "SystemProgram"
        case .tokenProgram: "TokenProgram"
        case .associatedTokenProgram: "AssociatedTokenProgram"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.SolDataCriterion.Idls {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["address", "instructions"]) { return .idl(try Coinbase.DeveloperPlatform.Idl.coder.parse(json: json)) }
                if json.isString && [.string("SystemProgram"), .string("TokenProgram"), .string("AssociatedTokenProgram")].contains(json) {
                    return .choice(try Coinbase.DeveloperPlatform.SolDataCriterion.Idls.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Coinbase.DeveloperPlatform.SolDataCriterion.Idls.Choice.coder.json(value)
                case .idl(let value): try Coinbase.DeveloperPlatform.Idl.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.SolDataCriterion.Idls {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case systemProgram
        case tokenProgram
        case associatedTokenProgram
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.SolDataCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case solData
    }
}

extension Coinbase.DeveloperPlatform.SolDataCriterion {
    public enum Idls: Hashable, Sendable, JSON.Coded {
        indirect case choice(Coinbase.DeveloperPlatform.SolDataCriterion.Idls.Choice)
        indirect case idl(Coinbase.DeveloperPlatform.Idl)
        case other(JSON)
    }
}
