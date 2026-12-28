public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsW9Attestation: Hashable, Sendable, JSON.Coded {
        public let form: Coinbase.DeveloperPlatform.UsW9Attestation.Form
        @Named("edeliveryConsent")
        public var edeliveryConsent: Bool
        @Named("acceptedAt")
        public var acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("isExemptBackupWithholding")
        public var isExemptBackupWithholding: Bool

        public init(edeliveryConsent: Bool, acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, isExemptBackupWithholding: Bool) {
            self.edeliveryConsent = edeliveryConsent
            self.acceptedAt = acceptedAt
            self.isExemptBackupWithholding = isExemptBackupWithholding
            self.form = .usW9
        }

        private init(form: Coinbase.DeveloperPlatform.UsW9Attestation.Form, edeliveryConsent: Bool, acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, isExemptBackupWithholding: Bool) {
            self.form = form
            self.edeliveryConsent = edeliveryConsent
            self.acceptedAt = acceptedAt
            self.isExemptBackupWithholding = isExemptBackupWithholding
        }
    }
}

extension Coinbase.DeveloperPlatform.UsW9Attestation.Form {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.UsW9Attestation {
    public enum Form: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usW9 = "us_w9"
    }
}
