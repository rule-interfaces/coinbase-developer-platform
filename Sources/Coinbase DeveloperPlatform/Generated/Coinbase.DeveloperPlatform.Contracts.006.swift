public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct DepositDestinations: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var depositDestinations: Coinbase.DeveloperPlatform.Path.DepositDestinations { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.DepositDestinations {
    public func list(
        accountId: String? = nil,
        address: String? = nil,
        type: String? = nil,
        network: String? = nil,
        status: CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.ListQuery.Status? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.DepositDestinations.Reply.List {
        try await self.contract.depositDestinations.list(
            CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.ListQuery(
                accountId: accountId,
                address: address,
                type: type,
                network: network,
                status: status,
                pageSize: pageSize,
                pageToken: pageToken
            )
        )
    }

    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.CreateHeaders,
        _ request: Coinbase.DeveloperPlatform.CreateDepositDestinationRequest
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.DepositDestination {
        try await self.contract.depositDestinations.create(headers, request)
    }
}
