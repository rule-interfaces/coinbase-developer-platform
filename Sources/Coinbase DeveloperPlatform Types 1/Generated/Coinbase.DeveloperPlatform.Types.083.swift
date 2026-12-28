public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialServiceProviderIdentifier: Hashable, Sendable, JSON.Coded {
        public var type: Coinbase.DeveloperPlatform.FinancialServiceProviderIdentifier.TypeValue
        public var value: String

        public init(type: Coinbase.DeveloperPlatform.FinancialServiceProviderIdentifier.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension Coinbase.DeveloperPlatform.FinancialServiceProviderIdentifier.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "registry_id": .registryId
            case "lei": .lei
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .registryId: "registry_id"
        case .lei: "lei"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.FinancialServiceProviderIdentifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case registryId
        case lei
        case other(String)
    }
}
