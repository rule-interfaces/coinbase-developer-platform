import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IneligibleWalletMandateApprovalAddresses: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var code: Coinbase.DeveloperPlatform.IneligibleWalletMandateApprovalAddresses.Code
        public var message: String
        @Named("fundsRequired")
        public var fundsRequired: [Coinbase.DeveloperPlatform.WalletMandateApprovalFundsRequirement]?

        public init(
            address: String,
            code: Coinbase.DeveloperPlatform.IneligibleWalletMandateApprovalAddresses.Code,
            message: String,
            fundsRequired: [Coinbase.DeveloperPlatform.WalletMandateApprovalFundsRequirement]? = nil
        ) {
            self.address = address
            self.code = code
            self.message = message
            self.fundsRequired = fundsRequired
        }
    }
}

extension Coinbase.DeveloperPlatform.IneligibleWalletMandateApprovalAddresses.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "insufficient_funds": .insufficientFunds
            case "superseded_by_preferred_option": .supersededByPreferredOption
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .insufficientFunds: "insufficient_funds"
        case .supersededByPreferredOption: "superseded_by_preferred_option"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.IneligibleWalletMandateApprovalAddresses {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case insufficientFunds
        case supersededByPreferredOption
        case other(String)
    }
}
