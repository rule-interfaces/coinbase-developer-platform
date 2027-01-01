public import Coder
public import Coinbase_DeveloperPlatform_Contracts_2
public import IETF_RFC_3986

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions {
    public struct Revoke: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions {
    public var revoke: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions.Revoke { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions.Revoke {
    public func create(
        network: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.Create.Network,
        permissionHash: String,
        paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation {
        try await self.contract.evm.smartAccounts.spendPermissions.revoke.create(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.Create(network: network, permissionHash: permissionHash, paymasterUrl: paymasterUrl)
        )
    }
}
