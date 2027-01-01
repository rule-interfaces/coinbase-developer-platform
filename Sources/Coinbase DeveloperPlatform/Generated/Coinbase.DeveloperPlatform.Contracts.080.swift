public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Sign {
    public struct TypedData: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Sign {
    public var typedData: Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Sign.TypedData { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Sign.TypedData {
    public func create(
        domain: Coinbase.DeveloperPlatform.EIP712Domain,
        types: JSON,
        primaryType: String,
        message: JSON,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Reply.Create {
        try await self.contract.evm.accounts.sign.typedData.create(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Request.Create(domain: domain, types: types, primaryType: primaryType, message: message)
        )
    }
}
