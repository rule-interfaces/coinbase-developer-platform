public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Individual: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(firstName: String? = nil, lastName: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
        }
    }
}
