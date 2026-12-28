import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IosAttestationPayload: Hashable, Sendable, JSON.Coded {
        @Named("keyId")
        public var keyId: String
        public var attestation: String
        @Named("bundleId")
        public var bundleId: String

        public init(keyId: String, attestation: String, bundleId: String) {
            self.keyId = keyId
            self.attestation = attestation
            self.bundleId = bundleId
        }
    }
}
