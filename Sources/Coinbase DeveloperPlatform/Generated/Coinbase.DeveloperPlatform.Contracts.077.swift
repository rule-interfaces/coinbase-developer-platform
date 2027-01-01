public import Coinbase_DeveloperPlatform_Contracts_2

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item {
    public struct Sign: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item {
    public var sign: Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Sign { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Sign {
    public func callAsFunction(
        hash: String,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.Reply.CallAsFunction {
        try await self.contract.evm.accounts.sign(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.RequestValues.CallAsFunctionHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.RequestValues.CallAsFunction(hash: hash)
        )
    }
}
