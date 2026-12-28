public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lend: Lend.Interface, Sendable {
        public protocol Interface {
            var vaults: CoinbaseDeveloperPlatformContracts2.Lend.Vaults { get }
            var positions: CoinbaseDeveloperPlatformContracts2.Lend.Positions { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Lend: HTTP.Interface {}
