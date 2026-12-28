public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAuthentication: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EmailAuthentication.TypeValue
        public var email: Coder::Coder.Text<Email::Email.Address>

        public init(email: Coder::Coder.Text<Email::Email.Address>) {
            self.email = email
            self.type = .email
        }

        private init(type: Coinbase.DeveloperPlatform.EmailAuthentication.TypeValue, email: Coder::Coder.Text<Email::Email.Address>) {
            self.type = type
            self.email = email
        }
    }
}

extension Coinbase.DeveloperPlatform.EmailAuthentication.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EmailAuthentication {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}
