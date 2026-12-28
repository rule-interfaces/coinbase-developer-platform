public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform {
    @frozen public struct Key: Hashable, Sendable {
        public let identifier: String
        public let secret: Secret

        public init(identifier: String, secret: Secret) {
            self.identifier = identifier
            self.secret = secret
        }
    }
}
