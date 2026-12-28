public import Coder
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension CoinbaseDeveloperPlatformContracts2.Evm.Eip7702 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DelegationOperations: DelegationOperations.Interface, Sendable {
        public protocol Interface {
            func get(delegationOperationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmEip7702DelegationOperation
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Eip7702.DelegationOperations: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.Eip7702.DelegationOperations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/evm/eip7702/delegation-operations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
