public import Coinbase_DeveloperPlatform_Contracts_2

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Eip7702 {
    public struct Delegation: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Eip7702 {
    public var delegation: Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Eip7702.Delegation { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Eip7702.Delegation {
    public func create(
        network: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.Create.Network,
        enableSpendPermissions: Bool? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Reply.Create {
        try await self.contract.evm.accounts.eip7702.delegation.create(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.Create(network: network, enableSpendPermissions: enableSpendPermissions)
        )
    }
}
