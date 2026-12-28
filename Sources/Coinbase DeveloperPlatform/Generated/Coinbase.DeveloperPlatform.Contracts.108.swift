public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm {
    public struct Faucet: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm {
    public var faucet: Coinbase.DeveloperPlatform.Path.Evm.Faucet { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Faucet {
    public func create(
        network: CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create.Network,
        address: String,
        token: CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create.Token
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Reply.Create {
        try await self.contract.evm.faucet.create(CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create(network: network, address: address, token: token))
    }
}
