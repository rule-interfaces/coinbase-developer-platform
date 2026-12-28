public import Coder
import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_9562

extension Coinbase.DeveloperPlatform.Path.Evm.Eip7702 {
    public struct DelegationOperation: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let delegationOperationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Eip7702 {
    public func delegationOperation(_ delegationOperationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Coinbase.DeveloperPlatform.Path.Evm.Eip7702.DelegationOperation {
        .init(contract: contract, delegationOperationId: delegationOperationId)
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Eip7702.DelegationOperation {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmEip7702DelegationOperation {
        try await self.contract.evm.eip7702.delegationOperations.get(delegationOperationId: self.delegationOperationId)
    }
}
