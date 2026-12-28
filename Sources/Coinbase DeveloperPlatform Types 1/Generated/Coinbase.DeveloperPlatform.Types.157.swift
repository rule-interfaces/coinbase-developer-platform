import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountUS: Hashable, Sendable, JSON.Coded {
        @Named("accountType")
        public let accountType: Coinbase.DeveloperPlatform.BankAccountUS.AccountType
        public let currency: Coinbase.DeveloperPlatform.BankAccountUS.Currency
        @Named("bankName")
        public var bankName: String
        @Named("beneficiaryName")
        public var beneficiaryName: String
        @Named("routingNumber")
        public var routingNumber: String
        @Named("accountNumber")
        public var accountNumber: String
        @Named("supportedRails")
        public var supportedRails: [Coinbase.DeveloperPlatform.BankAccountUS.SupportedRails]
        @Named("bankAddress")
        public var bankAddress: String?
        @Named("referenceCode")
        public var referenceCode: String?

        public init(
            bankName: String,
            beneficiaryName: String,
            routingNumber: String,
            accountNumber: String,
            supportedRails: [Coinbase.DeveloperPlatform.BankAccountUS.SupportedRails],
            bankAddress: String? = nil,
            referenceCode: String? = nil
        ) {
            self.bankName = bankName
            self.beneficiaryName = beneficiaryName
            self.routingNumber = routingNumber
            self.accountNumber = accountNumber
            self.supportedRails = supportedRails
            self.bankAddress = bankAddress
            self.referenceCode = referenceCode
            self.accountType = .usBank
            self.currency = .usd
        }

        private init(
            accountType: Coinbase.DeveloperPlatform.BankAccountUS.AccountType,
            currency: Coinbase.DeveloperPlatform.BankAccountUS.Currency,
            bankName: String,
            beneficiaryName: String,
            routingNumber: String,
            accountNumber: String,
            supportedRails: [Coinbase.DeveloperPlatform.BankAccountUS.SupportedRails],
            bankAddress: String?,
            referenceCode: String?
        ) {
            self.accountType = accountType
            self.currency = currency
            self.bankName = bankName
            self.beneficiaryName = beneficiaryName
            self.routingNumber = routingNumber
            self.accountNumber = accountNumber
            self.supportedRails = supportedRails
            self.bankAddress = bankAddress
            self.referenceCode = referenceCode
        }
    }
}

extension Coinbase.DeveloperPlatform.BankAccountUS.AccountType {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.BankAccountUS.Currency {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.BankAccountUS.SupportedRails {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "fedwire": .fedwire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .fedwire: "fedwire"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.BankAccountUS {
    public enum AccountType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usBank = "us_bank"
    }
}

extension Coinbase.DeveloperPlatform.BankAccountUS {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd
    }
}

extension Coinbase.DeveloperPlatform.BankAccountUS {
    public enum SupportedRails: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case fedwire
        case other(String)
    }
}
