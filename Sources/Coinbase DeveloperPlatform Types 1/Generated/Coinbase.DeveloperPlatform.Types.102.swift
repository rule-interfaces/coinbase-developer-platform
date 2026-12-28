import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmsAuthentication: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SmsAuthentication.TypeValue
        @Named("phoneNumber")
        public var phoneNumber: String

        public init(phoneNumber: String) {
            self.phoneNumber = phoneNumber
            self.type = .sms
        }

        private init(type: Coinbase.DeveloperPlatform.SmsAuthentication.TypeValue, phoneNumber: String) {
            self.type = type
            self.phoneNumber = phoneNumber
        }
    }
}

extension Coinbase.DeveloperPlatform.SmsAuthentication.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SmsAuthentication {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sms
    }
}
