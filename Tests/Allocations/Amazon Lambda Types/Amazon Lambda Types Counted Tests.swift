#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Lambda_Types
    import Benchmark
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Failure of a call`() {
            Self.record("Amazon.Lambda.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Amazon.Lambda.Failure.unreachable(HTTP.Router.Error.mismatch))
            }
            Self.record("Amazon.Lambda.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Amazon.Lambda.Failure.unreadable(.mismatch))
            }
        }

        @Test
        func `Refusal without a document`() {
            let refusal = Amazon.Lambda.Failure.refusal
            let refused = Amazon.Lambda.Failure.refused(.badRequest, reason: nil)
            Self.record("Amazon.Lambda.Failure.Refusal.parse(_:)", expected: 0) {
                var response = HTTP.Router.Response(status: .badRequest)
                do throws(HTTP.Router.Error) { Benchmark.consume(try refusal.parse(&response)) } catch {}
            }
            Self.record("Amazon.Lambda.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) { try refusal.serialize(refused, into: &response) } catch {}
                Benchmark.consume(response)
            }
        }
    }
#endif
