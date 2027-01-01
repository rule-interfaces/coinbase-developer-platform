public import Coder
public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_9562

extension Coinbase.DeveloperPlatform.Path {
    public struct Customers: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var customers: Coinbase.DeveloperPlatform.Path.Customers { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Customers {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Customers.Reply.List {
        try await self.contract.customers.list(CoinbaseDeveloperPlatformContracts1.Customers.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        capabilities: Coinbase.DeveloperPlatform.CapabilitiesMapInput? = nil,
        individual: Coinbase.DeveloperPlatform.IndividualInput? = nil,
        projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        tosAcceptances: [Coinbase.DeveloperPlatform.TosAcceptance]? = nil,
        taxAttestations: [Coinbase.DeveloperPlatform.UsW9Attestation]? = nil,
        compliance: Coinbase.DeveloperPlatform.Compliance? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Customer {
        try await self.contract.customers.create(
            CoinbaseDeveloperPlatformContracts1.Customers.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.Customers.Request.Create(
                capabilities: capabilities,
                individual: individual,
                projectIds: projectIds,
                tosAcceptances: tosAcceptances,
                taxAttestations: taxAttestations,
                compliance: compliance
            )
        )
    }
}
