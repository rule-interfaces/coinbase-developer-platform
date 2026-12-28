public import Coder
public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3986
public import JSON

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item {
    public struct UserOperations: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item {
    public var userOperations: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.UserOperations { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.UserOperations {
    public func create(
        network: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request.Create.Network,
        calls: [Coinbase.DeveloperPlatform.EvmCall],
        paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        paymasterContext: JSON? = nil,
        dataSuffix: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation {
        try await self.contract.evm.smartAccounts.userOperations.create(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request.Create(
                network: network,
                calls: calls,
                paymasterUrl: paymasterUrl,
                paymasterContext: paymasterContext,
                dataSuffix: dataSuffix
            )
        )
    }
}
