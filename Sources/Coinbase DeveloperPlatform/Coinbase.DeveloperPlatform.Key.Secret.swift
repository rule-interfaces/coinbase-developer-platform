public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Key {
    @frozen public struct Secret: Hashable, Sendable {
        package let text: String

        public init(_ text: String) {
            self.text = text
        }
    }
}

extension Coinbase.DeveloperPlatform.Key.Secret: CustomReflectable {
    public var customMirror: Mirror { Mirror(self, children: ["text": "hidden"]) }
}
