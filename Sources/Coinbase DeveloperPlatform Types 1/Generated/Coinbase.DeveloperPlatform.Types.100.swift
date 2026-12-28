public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MFAMethods: Hashable, Sendable, JSON.Coded {
        @Named("enrollmentPromptedAt")
        public var enrollmentPromptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var totp: Coinbase.DeveloperPlatform.MFAMethods.Totp?
        public var sms: Coinbase.DeveloperPlatform.MFAMethods.Sms?

        public init(
            enrollmentPromptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totp: Coinbase.DeveloperPlatform.MFAMethods.Totp? = nil,
            sms: Coinbase.DeveloperPlatform.MFAMethods.Sms? = nil
        ) {
            self.enrollmentPromptedAt = enrollmentPromptedAt
            self.totp = totp
            self.sms = sms
        }
    }
}

extension Coinbase.DeveloperPlatform.MFAMethods {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totp: Hashable, Sendable, JSON.Coded {
        @Named("enrolledAt")
        public var enrolledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(enrolledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.enrolledAt = enrolledAt
        }
    }
}

extension Coinbase.DeveloperPlatform.MFAMethods {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sms: Hashable, Sendable, JSON.Coded {
        @Named("enrolledAt")
        public var enrolledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(enrolledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.enrolledAt = enrolledAt
        }
    }
}
