import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendPermission: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var spender: String
        public var token: String
        public var allowance: String
        public var period: String
        public var start: String
        public var end: String
        public var salt: String
        @Named("extraData")
        public var extraData: String

        public init(account: String, spender: String, token: String, allowance: String, period: String, start: String, end: String, salt: String, extraData: String) {
            self.account = account
            self.spender = spender
            self.token = token
            self.allowance = allowance
            self.period = period
            self.start = start
            self.end = end
            self.salt = salt
            self.extraData = extraData
        }
    }
}
