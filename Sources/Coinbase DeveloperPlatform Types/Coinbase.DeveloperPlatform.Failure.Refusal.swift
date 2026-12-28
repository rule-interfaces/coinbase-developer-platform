import Byte
public import Coder
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Coinbase.DeveloperPlatform.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Coinbase.DeveloperPlatform.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Coinbase.DeveloperPlatform.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Coinbase.DeveloperPlatform.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Coinbase.DeveloperPlatform.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Coinbase.DeveloperPlatform.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, type: explanation?.kind, message: explanation?.message, correlation: explanation?.correlation)
    }

    public func serialize(_ output: Coinbase.DeveloperPlatform.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let type, let message, let correlation) = output else { throw .unprintable }
        buffer.status = status
        guard type != nil || message != nil || correlation != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Coinbase.DeveloperPlatform.Failure.Explanation.coder.serialize(
                Coinbase.DeveloperPlatform.Failure.Explanation(kind: type, message: message, correlation: correlation),
                into: &text
            )
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Coinbase.DeveloperPlatform.Failure.Refusal: Swift.Equatable {}
extension Coinbase.DeveloperPlatform.Failure.Refusal: Swift.Hashable {}
