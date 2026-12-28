import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402BatchSettlementClaimPayload: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.X402BatchSettlementClaimPayload.TypeValue
        public var claims: [Coinbase.DeveloperPlatform.X402BatchSettlementClaim]
        @Named("claimAuthorizerSignature")
        public var claimAuthorizerSignature: String?

        public init(claims: [Coinbase.DeveloperPlatform.X402BatchSettlementClaim], claimAuthorizerSignature: String? = nil) {
            self.claims = claims
            self.claimAuthorizerSignature = claimAuthorizerSignature
            self.type = .claim
        }

        private init(type: Coinbase.DeveloperPlatform.X402BatchSettlementClaimPayload.TypeValue, claims: [Coinbase.DeveloperPlatform.X402BatchSettlementClaim], claimAuthorizerSignature: String?) {
            self.type = type
            self.claims = claims
            self.claimAuthorizerSignature = claimAuthorizerSignature
        }
    }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementClaimPayload.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementClaimPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case claim
    }
}
