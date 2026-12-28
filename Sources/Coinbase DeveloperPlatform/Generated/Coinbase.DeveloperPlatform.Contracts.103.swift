import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item {
    public struct UserOperation: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
        package let userOpHash: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item {
    public func userOperation(_ userOpHash: String) -> Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.UserOperation { .init(contract: contract, address: address, userOpHash: userOpHash) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.UserOperation {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation {
        try await self.contract.evm.smartAccounts.userOperations.get(address: self.address, userOpHash: self.userOpHash)
    }

    public func send(signature: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation {
        try await self.contract.evm.smartAccounts.userOperations.send(
            address: self.address,
            userOpHash: self.userOpHash,
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request.Send(signature: signature)
        )
    }
}
