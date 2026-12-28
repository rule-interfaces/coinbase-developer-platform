public import Coder
public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Email

extension Coinbase.DeveloperPlatform.Path.EndUsers {
    public struct Lookup: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.EndUsers {
    public var lookup: Coinbase.DeveloperPlatform.Path.EndUsers.Lookup { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.EndUsers.Lookup {
    public func get(
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        oauthProvider: CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Request.GetQuery.OauthProvider? = nil,
        oauthSubject: String? = nil,
        phoneNumber: String? = nil,
        siweAddress: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Reply.Get {
        try await self.contract.endUsers.lookup.get(
            CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Request.GetQuery(
                email: email,
                oauthProvider: oauthProvider,
                oauthSubject: oauthSubject,
                phoneNumber: phoneNumber,
                siweAddress: siweAddress
            )
        )
    }
}
