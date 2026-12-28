import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402BatchSettlementChannelConfig: Hashable, Sendable, JSON.Coded {
        public var payer: String
        @Named("payerAuthorizer")
        public var payerAuthorizer: String
        public var receiver: String
        @Named("receiverAuthorizer")
        public var receiverAuthorizer: String
        public var token: String
        @Named("withdrawDelay")
        public var withdrawDelay: Int64
        public var salt: String

        public init(payer: String, payerAuthorizer: String, receiver: String, receiverAuthorizer: String, token: String, withdrawDelay: Int64, salt: String) {
            self.payer = payer
            self.payerAuthorizer = payerAuthorizer
            self.receiver = receiver
            self.receiverAuthorizer = receiverAuthorizer
            self.token = token
            self.withdrawDelay = withdrawDelay
            self.salt = salt
        }
    }
}
