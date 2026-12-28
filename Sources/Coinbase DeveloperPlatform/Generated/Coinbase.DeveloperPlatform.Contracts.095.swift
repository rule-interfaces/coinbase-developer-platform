public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.UserOperations {
    public struct PrepareAndSend: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.UserOperations {
    public var prepareAndSend: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.UserOperations.PrepareAndSend { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.UserOperations.PrepareAndSend {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation {
        try await self.contract.evm.smartAccounts.userOperations.prepareAndSend.create(address: self.address, headers, request)
    }
}
