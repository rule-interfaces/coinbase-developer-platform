import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public struct Verification: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let verificationId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public func verification(_ verificationId: String) -> Coinbase.DeveloperPlatform.Path.Onramp.Verification { .init(contract: contract, verificationId: verificationId) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Verification {
    public func submit(otpCode: String, xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.OnrampVerificationConfirmation {
        try await self.contract.onramp.verifications.submit(
            verificationId: self.verificationId,
            CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.SubmitHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Submit(otpCode: otpCode)
        )
    }
}
