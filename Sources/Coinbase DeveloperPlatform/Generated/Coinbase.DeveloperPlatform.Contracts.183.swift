public import Coder
import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_9562

extension Coinbase.DeveloperPlatform.Path {
    public struct Customer: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let customerId: String
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public func customer(_ customerId: String) -> Coinbase.DeveloperPlatform.Path.Customer { .init(contract: contract, customerId: customerId) }
}

extension Coinbase.DeveloperPlatform.Path.Customer {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Customer { try await self.contract.customers.get(customerId: self.customerId) }

    public func update(
        type: String? = nil,
        capabilities: Coinbase.DeveloperPlatform.CapabilitiesMapInput? = nil,
        individual: Coinbase.DeveloperPlatform.IndividualInput? = nil,
        projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        tosAcceptances: [Coinbase.DeveloperPlatform.TosAcceptance]? = nil,
        taxAttestations: [Coinbase.DeveloperPlatform.UsW9Attestation]? = nil,
        compliance: Coinbase.DeveloperPlatform.Compliance? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Customer {
        try await self.contract.customers.update(
            customerId: self.customerId,
            CoinbaseDeveloperPlatformContracts1.Customers.Request.UpdateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.Customers.Request.Update(
                type: type,
                capabilities: capabilities,
                individual: individual,
                projectIds: projectIds,
                tosAcceptances: tosAcceptances,
                taxAttestations: taxAttestations,
                compliance: compliance
            )
        )
    }

    public func delete(xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) {
        try await self.contract.customers.delete(customerId: self.customerId, CoinbaseDeveloperPlatformContracts1.Customers.Request.DeleteHeaders(xIdempotencyKey: xIdempotencyKey))
    }
}
