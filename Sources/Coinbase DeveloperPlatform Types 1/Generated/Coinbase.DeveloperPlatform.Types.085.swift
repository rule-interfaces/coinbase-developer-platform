import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IneligibleWalletAuthorizationAddress: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var code: Coinbase.DeveloperPlatform.IneligibleWalletAuthorizationAddress.Code
        public var message: String
        @Named("fundsRequired")
        public var fundsRequired: [Coinbase.DeveloperPlatform.WalletAuthorizationFundsRequirement]?

        public init(
            address: String,
            code: Coinbase.DeveloperPlatform.IneligibleWalletAuthorizationAddress.Code,
            message: String,
            fundsRequired: [Coinbase.DeveloperPlatform.WalletAuthorizationFundsRequirement]? = nil
        ) {
            self.address = address
            self.code = code
            self.message = message
            self.fundsRequired = fundsRequired
        }
    }
}

extension Coinbase.DeveloperPlatform.IneligibleWalletAuthorizationAddress.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "insufficient_funds": .insufficientFunds
            case "superseded_by_preferred_option": .supersededByPreferredOption
            case "option_unavailable": .optionUnavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .insufficientFunds: "insufficient_funds"
        case .supersededByPreferredOption: "superseded_by_preferred_option"
        case .optionUnavailable: "option_unavailable"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.IneligibleWalletAuthorizationAddress {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case insufficientFunds
        case supersededByPreferredOption
        case optionUnavailable
        case other(String)
    }
}
