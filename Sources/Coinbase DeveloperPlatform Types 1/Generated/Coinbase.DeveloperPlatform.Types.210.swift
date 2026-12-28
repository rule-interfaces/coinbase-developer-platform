public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Idl: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var instructions: [Coinbase.DeveloperPlatform.Idl.Instructions]
        public var metadata: Coinbase.DeveloperPlatform.Idl.Metadata?
        public var types: [JSON]?

        public init(address: String, instructions: [Coinbase.DeveloperPlatform.Idl.Instructions], metadata: Coinbase.DeveloperPlatform.Idl.Metadata? = nil, types: [JSON]? = nil) {
            self.address = address
            self.instructions = instructions
            self.metadata = metadata
            self.types = types
        }
    }
}

extension Coinbase.DeveloperPlatform.Idl.Instructions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Args: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String

        public init(name: String, type: String) {
            self.name = name
            self.type = type
        }
    }
}

extension Coinbase.DeveloperPlatform.Idl.Instructions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accounts: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var writable: Bool?
        public var signer: Bool?

        public init(name: String, writable: Bool? = nil, signer: Bool? = nil) {
            self.name = name
            self.writable = writable
            self.signer = signer
        }
    }
}

extension Coinbase.DeveloperPlatform.Idl {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Instructions: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var discriminator: [Int64]
        public var args: [Coinbase.DeveloperPlatform.Idl.Instructions.Args]
        public var accounts: [Coinbase.DeveloperPlatform.Idl.Instructions.Accounts]?

        public init(name: String, discriminator: [Int64], args: [Coinbase.DeveloperPlatform.Idl.Instructions.Args], accounts: [Coinbase.DeveloperPlatform.Idl.Instructions.Accounts]? = nil) {
            self.name = name
            self.discriminator = discriminator
            self.args = args
            self.accounts = accounts
        }
    }
}

extension Coinbase.DeveloperPlatform.Idl {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var version: String?
        public var spec: String?

        public init(name: String? = nil, version: String? = nil, spec: String? = nil) {
            self.name = name
            self.version = version
            self.spec = spec
        }
    }
}
