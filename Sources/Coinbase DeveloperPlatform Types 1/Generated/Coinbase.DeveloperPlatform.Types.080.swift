public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailInstrument: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var asset: String

        public init(email: Coder::Coder.Text<Email::Email.Address>, asset: String) {
            self.email = email
            self.asset = asset
        }
    }
}
