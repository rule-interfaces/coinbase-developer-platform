public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts {
    public struct Item: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts {
    public func callAsFunction(_ address: String) -> Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmAccount { try await self.contract.evm.accounts.get(address: self.address) }

    public func update(name: String? = nil, accountPolicy: String? = nil, xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmAccount {
        try await self.contract.evm.accounts.update(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.UpdateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.Update(name: name, accountPolicy: accountPolicy)
        )
    }

    public func export(
        exportEncryptionKey: String,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Reply.ExportAddress {
        try await self.contract.evm.accounts.exportAddress(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.ExportAddressHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.ExportAddress(exportEncryptionKey: exportEncryptionKey)
        )
    }
}
