public import Coder
public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import IETF_RFC_3986

extension Coinbase.DeveloperPlatform.Path.X402 {
    public struct Validate: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.X402 {
    public var validate: Coinbase.DeveloperPlatform.Path.X402.Validate { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.X402.Validate {
    public func create(
        resource: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        method: CoinbaseDeveloperPlatformContracts2.X402.Validate.Request.Create.Method? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402ValidateResponse {
        try await self.contract.x402.validate.create(CoinbaseDeveloperPlatformContracts2.X402.Validate.Request.Create(resource: resource, method: method))
    }
}
