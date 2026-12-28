import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbiFunction: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.AbiFunction.TypeValue
        public var name: String
        public var inputs: [Coinbase.DeveloperPlatform.AbiParameter]
        public var outputs: [Coinbase.DeveloperPlatform.AbiParameter]
        @Named("stateMutability")
        public var stateMutability: Coinbase.DeveloperPlatform.AbiFunction.StateMutability
        public var constant: Bool?
        public var payable: Bool?
        public var gas: Int64?

        public init(
            name: String,
            inputs: [Coinbase.DeveloperPlatform.AbiParameter],
            outputs: [Coinbase.DeveloperPlatform.AbiParameter],
            stateMutability: Coinbase.DeveloperPlatform.AbiFunction.StateMutability,
            constant: Bool? = nil,
            payable: Bool? = nil,
            gas: Int64? = nil
        ) {
            self.name = name
            self.inputs = inputs
            self.outputs = outputs
            self.stateMutability = stateMutability
            self.constant = constant
            self.payable = payable
            self.gas = gas
            self.type = .function
        }

        private init(
            type: Coinbase.DeveloperPlatform.AbiFunction.TypeValue,
            name: String,
            inputs: [Coinbase.DeveloperPlatform.AbiParameter],
            outputs: [Coinbase.DeveloperPlatform.AbiParameter],
            stateMutability: Coinbase.DeveloperPlatform.AbiFunction.StateMutability,
            constant: Bool?,
            payable: Bool?,
            gas: Int64?
        ) {
            self.type = type
            self.name = name
            self.inputs = inputs
            self.outputs = outputs
            self.stateMutability = stateMutability
            self.constant = constant
            self.payable = payable
            self.gas = gas
        }
    }
}

extension Coinbase.DeveloperPlatform.AbiFunction.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.AbiFunction.StateMutability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pure": .pure
            case "view": .view
            case "nonpayable": .nonpayable
            case "payable": .payable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pure: "pure"
        case .view: "view"
        case .nonpayable: "nonpayable"
        case .payable: "payable"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.AbiFunction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension Coinbase.DeveloperPlatform.AbiFunction {
    public enum StateMutability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pure
        case view
        case nonpayable
        case payable
        case other(String)
    }
}
