public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndUser: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String
        @Named("authenticationMethods")
        public var authenticationMethods: [Coinbase.DeveloperPlatform.AuthenticationMethod]
        @Named("evmAccounts")
        public var evmAccounts: [String]
        @Named("evmAccountObjects")
        public var evmAccountObjects: [Coinbase.DeveloperPlatform.EndUserEvmAccount]
        @Named("evmSmartAccounts")
        public var evmSmartAccounts: [String]
        @Named("evmSmartAccountObjects")
        public var evmSmartAccountObjects: [Coinbase.DeveloperPlatform.EndUserEvmSmartAccount]
        @Named("solanaAccounts")
        public var solanaAccounts: [String]
        @Named("solanaAccountObjects")
        public var solanaAccountObjects: [Coinbase.DeveloperPlatform.EndUserSolanaAccount]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("mfaMethods")
        public var mfaMethods: Coinbase.DeveloperPlatform.MFAMethods?

        public init(
            userId: String,
            authenticationMethods: [Coinbase.DeveloperPlatform.AuthenticationMethod],
            evmAccounts: [String],
            evmAccountObjects: [Coinbase.DeveloperPlatform.EndUserEvmAccount],
            evmSmartAccounts: [String],
            evmSmartAccountObjects: [Coinbase.DeveloperPlatform.EndUserEvmSmartAccount],
            solanaAccounts: [String],
            solanaAccountObjects: [Coinbase.DeveloperPlatform.EndUserSolanaAccount],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            mfaMethods: Coinbase.DeveloperPlatform.MFAMethods? = nil
        ) {
            self.userId = userId
            self.authenticationMethods = authenticationMethods
            self.evmAccounts = evmAccounts
            self.evmAccountObjects = evmAccountObjects
            self.evmSmartAccounts = evmSmartAccounts
            self.evmSmartAccountObjects = evmSmartAccountObjects
            self.solanaAccounts = solanaAccounts
            self.solanaAccountObjects = solanaAccountObjects
            self.createdAt = createdAt
            self.mfaMethods = mfaMethods
        }
    }
}
