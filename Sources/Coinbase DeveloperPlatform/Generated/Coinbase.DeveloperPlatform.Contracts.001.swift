public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Contracts_3
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var accounts: CoinbaseDeveloperPlatformContracts1.Accounts { get }
            var customers: CoinbaseDeveloperPlatformContracts1.Customers { get }
            var depositDestinations: CoinbaseDeveloperPlatformContracts1.DepositDestinations { get }
            var transfers: CoinbaseDeveloperPlatformContracts1.Transfers { get }
            var paymentSessions: CoinbaseDeveloperPlatformContracts1.PaymentSessions { get }
            var mandates: CoinbaseDeveloperPlatformContracts1.Mandates { get }
            var acceptance: CoinbaseDeveloperPlatformContracts1.Acceptance { get }
            var disbursements: CoinbaseDeveloperPlatformContracts1.Disbursements { get }
            var endUsers: CoinbaseDeveloperPlatformContracts1.EndUsers { get }
            var embeddedWalletApi: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi { get }
            var evm: CoinbaseDeveloperPlatformContracts2.Evm { get }
            var lend: CoinbaseDeveloperPlatformContracts2.Lend { get }
            var policyEngine: CoinbaseDeveloperPlatformContracts2.PolicyEngine { get }
            var solana: CoinbaseDeveloperPlatformContracts2.Solana { get }
            var data: CoinbaseDeveloperPlatformContracts2.Data { get }
            var x402: CoinbaseDeveloperPlatformContracts2.X402 { get }
            var onramp: CoinbaseDeveloperPlatformContracts2.Onramp { get }
            var paymentMethods: CoinbaseDeveloperPlatformContracts3.PaymentMethods { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts.API: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias Accounts = CoinbaseDeveloperPlatformContracts1.Accounts
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias Customers = CoinbaseDeveloperPlatformContracts1.Customers
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias DepositDestinations = CoinbaseDeveloperPlatformContracts1.DepositDestinations
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias Transfers = CoinbaseDeveloperPlatformContracts1.Transfers
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias PaymentSessions = CoinbaseDeveloperPlatformContracts1.PaymentSessions
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias Mandates = CoinbaseDeveloperPlatformContracts1.Mandates
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias Acceptance = CoinbaseDeveloperPlatformContracts1.Acceptance
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias Disbursements = CoinbaseDeveloperPlatformContracts1.Disbursements
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias EndUsers = CoinbaseDeveloperPlatformContracts1.EndUsers
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias EmbeddedWalletApi = CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias Evm = CoinbaseDeveloperPlatformContracts2.Evm
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias Lend = CoinbaseDeveloperPlatformContracts2.Lend
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias PolicyEngine = CoinbaseDeveloperPlatformContracts2.PolicyEngine
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias Solana = CoinbaseDeveloperPlatformContracts2.Solana
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias Data = CoinbaseDeveloperPlatformContracts2.Data
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias X402 = CoinbaseDeveloperPlatformContracts2.X402
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias Onramp = CoinbaseDeveloperPlatformContracts2.Onramp
}

extension CoinbaseDeveloperPlatformContracts.API {
    public typealias PaymentMethods = CoinbaseDeveloperPlatformContracts3.PaymentMethods
}
