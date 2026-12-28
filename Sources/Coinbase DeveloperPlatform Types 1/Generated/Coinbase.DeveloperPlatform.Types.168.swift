public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BorrowProductAssetCapability: Hashable, Sendable, JSON.Coded {
        public var type: Coinbase.DeveloperPlatform.BorrowProductAssetCapability.TypeValue
        public var enabled: Bool

        public init(type: Coinbase.DeveloperPlatform.BorrowProductAssetCapability.TypeValue, enabled: Bool) {
            self.type = type
            self.enabled = enabled
        }
    }
}

extension Coinbase.DeveloperPlatform.BorrowProductAssetCapability.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "collateral": .collateral
            case "debt": .debt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .collateral: "collateral"
        case .debt: "debt"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.BorrowProductAssetCapability {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case collateral
        case debt
        case other(String)
    }
}
