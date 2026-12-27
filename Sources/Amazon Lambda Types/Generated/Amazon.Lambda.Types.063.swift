public import JSON

extension Amazon.Lambda {
    public enum InvokeWithResponseStreamResponseEvent: Hashable, Sendable, JSON.Coded {
        indirect case payloadChunk(Amazon.Lambda.InvokeResponseStreamUpdate)
        indirect case invokeComplete(Amazon.Lambda.InvokeWithResponseStreamCompleteEvent)
        case other(JSON)
    }
}

extension Amazon.Lambda.InvokeWithResponseStreamResponseEvent {
    public static var coder: Amazon.Lambda.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.Lambda.has(json, ["PayloadChunk"]) { return .payloadChunk(try Amazon.Lambda.InvokeResponseStreamUpdate.coder.parse(json: json["PayloadChunk"])) }
                if Amazon.Lambda.has(json, ["InvokeComplete"]) { return .invokeComplete(try Amazon.Lambda.InvokeWithResponseStreamCompleteEvent.coder.parse(json: json["InvokeComplete"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .payloadChunk(let value): .object([("PayloadChunk", try Amazon.Lambda.InvokeResponseStreamUpdate.coder.json(value))])
                case .invokeComplete(let value): .object([("InvokeComplete", try Amazon.Lambda.InvokeWithResponseStreamCompleteEvent.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
