public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnchainDataResult: Hashable, Sendable, JSON.Coded {
        public var result: [JSON]?
        public var schema: Coinbase.DeveloperPlatform.OnchainDataResult.Schema?
        public var metadata: Coinbase.DeveloperPlatform.OnchainDataResult.Metadata?

        public init(result: [JSON]? = nil, schema: Coinbase.DeveloperPlatform.OnchainDataResult.Schema? = nil, metadata: Coinbase.DeveloperPlatform.OnchainDataResult.Metadata? = nil) {
            self.result = result
            self.schema = schema
            self.metadata = metadata
        }
    }
}

extension Coinbase.DeveloperPlatform.OnchainDataResult.Schema.Columns.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "String": .string
            case "UInt8": .uInt8
            case "UInt16": .uInt16
            case "UInt32": .uInt32
            case "UInt64": .uInt64
            case "UInt128": .uInt128
            case "UInt256": .uInt256
            case "Int8": .int8
            case "Int16": .int16
            case "Int32": .int32
            case "Int64": .int64
            case "Int128": .int128
            case "Int256": .int256
            case "Float32": .float32
            case "Float64": .float64
            case "Bool": .bool
            case "Date": .date
            case "DateTime": .dateTime
            case "DateTime64": .dateTime64
            case "UUID": .uuid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "String"
        case .uInt8: "UInt8"
        case .uInt16: "UInt16"
        case .uInt32: "UInt32"
        case .uInt64: "UInt64"
        case .uInt128: "UInt128"
        case .uInt256: "UInt256"
        case .int8: "Int8"
        case .int16: "Int16"
        case .int32: "Int32"
        case .int64: "Int64"
        case .int128: "Int128"
        case .int256: "Int256"
        case .float32: "Float32"
        case .float64: "Float64"
        case .bool: "Bool"
        case .date: "Date"
        case .dateTime: "DateTime"
        case .dateTime64: "DateTime64"
        case .uuid: "UUID"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.OnchainDataResult.Schema.Columns {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case uInt8
        case uInt16
        case uInt32
        case uInt64
        case uInt128
        case uInt256
        case int8
        case int16
        case int32
        case int64
        case int128
        case int256
        case float32
        case float64
        case bool
        case date
        case dateTime
        case dateTime64
        case uuid
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.OnchainDataResult.Schema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Columns: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: Coinbase.DeveloperPlatform.OnchainDataResult.Schema.Columns.TypeValue?

        public init(name: String? = nil, type: Coinbase.DeveloperPlatform.OnchainDataResult.Schema.Columns.TypeValue? = nil) {
            self.name = name
            self.type = type
        }
    }
}

extension Coinbase.DeveloperPlatform.OnchainDataResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schema: Hashable, Sendable, JSON.Coded {
        public var columns: [Coinbase.DeveloperPlatform.OnchainDataResult.Schema.Columns]?

        public init(columns: [Coinbase.DeveloperPlatform.OnchainDataResult.Schema.Columns]? = nil) {
            self.columns = columns
        }
    }
}

extension Coinbase.DeveloperPlatform.OnchainDataResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var cached: Bool?
        @Named("executionTimestamp")
        public var executionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("executionTimeMs")
        public var executionTimeMs: Int64?
        @Named("rowCount")
        public var rowCount: Int64?

        public init(cached: Bool? = nil, executionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, executionTimeMs: Int64? = nil, rowCount: Int64? = nil) {
            self.cached = cached
            self.executionTimestamp = executionTimestamp
            self.executionTimeMs = executionTimeMs
            self.rowCount = rowCount
        }
    }
}
