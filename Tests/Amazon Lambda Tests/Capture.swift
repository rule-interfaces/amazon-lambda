import Amazon_Lambda
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Synchronization

/// Answers every request with one reply and keeps what was asked.
final class Capture: Sendable {
    // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
    private let asked = Mutex<[HTTP.Router.Request]>([])
    private let reply: HTTP.Router.Response

    init(_ reply: HTTP.Router.Response) { self.reply = reply }

    var requests: [HTTP.Router.Request] { asked.withLock { $0 } }

    var api: Amazon.Lambda.API {
        Amazon.Lambda.API(sending: { (request: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            self.asked.withLock { $0.append(request) }
            return self.reply
        })
    }
}

func field(_ name: String, _ value: String) -> HTTP.Field { HTTP.Field(name: .init(unchecked: name), value: .init(unchecked: value)) }
