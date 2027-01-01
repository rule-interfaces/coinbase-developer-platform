public import Coder
public import Coinbase_DeveloperPlatform_Contracts_2
public import IETF_RFC_3986

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item {
    public struct SpendPermissions: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item {
    public var spendPermissions: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions {
    public func callAsFunction(
        network: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.RequestValues.CallAsFunction.Network,
        spender: String,
        token: String,
        allowance: String,
        period: String,
        start: String,
        end: String,
        salt: String? = nil,
        extraData: String? = nil,
        paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation {
        try await self.contract.evm.smartAccounts.spendPermissions(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.RequestValues.CallAsFunctionHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.RequestValues.CallAsFunction(
                network: network,
                spender: spender,
                token: token,
                allowance: allowance,
                period: period,
                start: start,
                end: end,
                salt: salt,
                extraData: extraData,
                paymasterUrl: paymasterUrl
            )
        )
    }
}
