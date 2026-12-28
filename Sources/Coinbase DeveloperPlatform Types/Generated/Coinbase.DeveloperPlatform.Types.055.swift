import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFiatDepositDestinationRequest: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public let type: Coinbase.DeveloperPlatform.CreateFiatDepositDestinationRequest.TypeValue
        public var fiat: Coinbase.DeveloperPlatform.CreateDepositDestinationFiat
        public var target: Coinbase.DeveloperPlatform.DepositDestinationTarget?
        public var metadata: [String: String]?
        public var compliance: Coinbase.DeveloperPlatform.Compliance?

        public init(
            accountId: String,
            fiat: Coinbase.DeveloperPlatform.CreateDepositDestinationFiat,
            target: Coinbase.DeveloperPlatform.DepositDestinationTarget? = nil,
            metadata: [String: String]? = nil,
            compliance: Coinbase.DeveloperPlatform.Compliance? = nil
        ) {
            self.accountId = accountId
            self.fiat = fiat
            self.target = target
            self.metadata = metadata
            self.compliance = compliance
            self.type = .fiat
        }

        private init(
            accountId: String,
            type: Coinbase.DeveloperPlatform.CreateFiatDepositDestinationRequest.TypeValue,
            fiat: Coinbase.DeveloperPlatform.CreateDepositDestinationFiat,
            target: Coinbase.DeveloperPlatform.DepositDestinationTarget?,
            metadata: [String: String]?,
            compliance: Coinbase.DeveloperPlatform.Compliance?
        ) {
            self.accountId = accountId
            self.type = type
            self.fiat = fiat
            self.target = target
            self.metadata = metadata
            self.compliance = compliance
        }
    }
}

extension Coinbase.DeveloperPlatform.CreateFiatDepositDestinationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.CreateFiatDepositDestinationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fiat
    }
}
