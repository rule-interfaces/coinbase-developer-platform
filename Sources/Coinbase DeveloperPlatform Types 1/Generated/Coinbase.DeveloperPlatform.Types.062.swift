public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IosAttestationRegistrationResponse: Hashable, Sendable, JSON.Coded {
        @Named("keyId")
        public var keyId: String
        public let platform: Coinbase.DeveloperPlatform.IosAttestationRegistrationResponse.Platform
        @Named("appId")
        public var appId: String
        @Named("attestedAt")
        public var attestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(keyId: String, appId: String, attestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.keyId = keyId
            self.appId = appId
            self.attestedAt = attestedAt
            self.platform = .ios
        }

        private init(keyId: String, platform: Coinbase.DeveloperPlatform.IosAttestationRegistrationResponse.Platform, appId: String, attestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.keyId = keyId
            self.platform = platform
            self.appId = appId
            self.attestedAt = attestedAt
        }
    }
}

extension Coinbase.DeveloperPlatform.IosAttestationRegistrationResponse.Platform {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.IosAttestationRegistrationResponse {
    public enum Platform: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ios
    }
}
