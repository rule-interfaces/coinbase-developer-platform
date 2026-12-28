public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct Mandates: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var mandates: Coinbase.DeveloperPlatform.Path.Mandates { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Mandates {
    public func list(
        address: String? = nil,
        network: CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery.Network? = nil,
        status: CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery.Status? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Mandates.Reply.List {
        try await self.contract.mandates.list(
            CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery(address: address, network: network, status: status, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts1.Mandates.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.Mandates.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Mandate {
        try await self.contract.mandates.create(headers, request)
    }
}
