import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.Lambda {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvokeResponseStreamUpdate: Hashable, Sendable, JSON.Coded {
        @Named("Payload")
        public var payload: IETF.RFC.`4648`.Base64.Bytes?

        public init(payload: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.payload = payload
        }
    }
}

extension Amazon.Lambda.InvokeResponseStreamUpdate: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "payload": payload.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}
