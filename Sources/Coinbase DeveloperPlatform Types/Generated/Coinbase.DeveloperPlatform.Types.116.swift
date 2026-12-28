import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402BatchSettlementDepositPayload: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.TypeValue
        @Named("channelConfig")
        public var channelConfig: Coinbase.DeveloperPlatform.X402BatchSettlementChannelConfig
        public var voucher: Coinbase.DeveloperPlatform.X402BatchSettlementVoucher
        public var deposit: Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.Deposit

        public init(
            channelConfig: Coinbase.DeveloperPlatform.X402BatchSettlementChannelConfig,
            voucher: Coinbase.DeveloperPlatform.X402BatchSettlementVoucher,
            deposit: Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.Deposit
        ) {
            self.channelConfig = channelConfig
            self.voucher = voucher
            self.deposit = deposit
            self.type = .deposit
        }

        private init(
            type: Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.TypeValue,
            channelConfig: Coinbase.DeveloperPlatform.X402BatchSettlementChannelConfig,
            voucher: Coinbase.DeveloperPlatform.X402BatchSettlementVoucher,
            deposit: Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.Deposit
        ) {
            self.type = type
            self.channelConfig = channelConfig
            self.voucher = voucher
            self.deposit = deposit
        }
    }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.Deposit.Authorization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Erc3009Authorization: Hashable, Sendable, JSON.Coded {
        @Named("validAfter")
        public var validAfter: String
        @Named("validBefore")
        public var validBefore: String
        public var salt: String
        public var signature: String

        public init(validAfter: String, validBefore: String, salt: String, signature: String) {
            self.validAfter = validAfter
            self.validBefore = validBefore
            self.salt = salt
            self.signature = signature
        }
    }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.Deposit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authorization: Hashable, Sendable, JSON.Coded {
        @Named("erc3009Authorization")
        public var erc3009Authorization: Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.Deposit.Authorization.Erc3009Authorization?

        public init(erc3009Authorization: Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.Deposit.Authorization.Erc3009Authorization? = nil) {
            self.erc3009Authorization = erc3009Authorization
        }
    }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deposit
    }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deposit: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var authorization: Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.Deposit.Authorization

        public init(amount: String, authorization: Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.Deposit.Authorization) {
            self.amount = amount
            self.authorization = authorization
        }
    }
}
