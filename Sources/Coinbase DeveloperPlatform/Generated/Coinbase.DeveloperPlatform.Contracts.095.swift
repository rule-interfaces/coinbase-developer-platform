public import Coder
public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3986
public import JSON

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
        network: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.Create.Network,
        calls: [Coinbase.DeveloperPlatform.EvmCall],
        paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        paymasterContext: JSON? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation {
        try await self.contract.evm.smartAccounts.userOperations.prepareAndSend.create(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.Create(
                network: network,
                calls: calls,
                paymasterUrl: paymasterUrl,
                paymasterContext: paymasterContext
            )
        )
    }
}
