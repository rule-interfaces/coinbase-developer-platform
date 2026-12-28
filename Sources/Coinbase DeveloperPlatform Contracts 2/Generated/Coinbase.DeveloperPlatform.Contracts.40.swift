import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Simulate: Simulate.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate.Request.CreateQuery,
                _ request: Coinbase.DeveloperPlatform.SimulatePoliciesRequest
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.PolicySimulationResult
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/policy-engine/simulate"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate.Request.CreateQuery.self)
        HTTP.Body.json(Coinbase.DeveloperPlatform.SimulatePoliciesRequest.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("groupType")
        public var groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate.Request.CreateQuery.GroupType?

        public init(groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate.Request.CreateQuery.GroupType? = nil) {
            self.groupType = groupType
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate.Request.CreateQuery.GroupType {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate.Request.CreateQuery {
    public enum GroupType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case project
        case entity
    }
}
