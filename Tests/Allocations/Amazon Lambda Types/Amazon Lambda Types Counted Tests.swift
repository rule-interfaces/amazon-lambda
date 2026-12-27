#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Lambda_Types
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import JSON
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

        @Test
        func `Mirrors that hide a value`() {
            let callbackDetails = Amazon.Lambda.CallbackDetails()
            let chainedInvokeDetails = Amazon.Lambda.ChainedInvokeDetails()
            let contextDetails = Amazon.Lambda.ContextDetails()
            let environmentResponse = Amazon.Lambda.EnvironmentResponse()
            let getDurableExecutionResponse = Amazon.Lambda.GetDurableExecutionResponse(durableExecutionArn: "a", durableExecutionName: "n", functionArn: "f", startTimestamp: 0, status: .running)
            let operationUpdate = Amazon.Lambda.OperationUpdate(id: "i", type: .step, action: .start)
            let stepDetails = Amazon.Lambda.StepDetails()
            Self.record("Amazon.Lambda.CallbackDetails.customMirror", expected: 5) { Benchmark.consume(callbackDetails.customMirror) }
            Self.record("Amazon.Lambda.ChainedInvokeDetails.customMirror", expected: 5) { Benchmark.consume(chainedInvokeDetails.customMirror) }
            Self.record("Amazon.Lambda.ContextDetails.customMirror", expected: 5) { Benchmark.consume(contextDetails.customMirror) }
            Self.record("Amazon.Lambda.EnvironmentResponse.customMirror", expected: 5) { Benchmark.consume(environmentResponse.customMirror) }
            Self.record("Amazon.Lambda.GetDurableExecutionResponse.customMirror", expected: 7) { Benchmark.consume(getDurableExecutionResponse.customMirror) }
            Self.record("Amazon.Lambda.OperationUpdate.customMirror", expected: 6) { Benchmark.consume(operationUpdate.customMirror) }
            Self.record("Amazon.Lambda.StepDetails.customMirror", expected: 5) { Benchmark.consume(stepDetails.customMirror) }
        }

        @Test
        func `Addresses of a region`() {
            Self.record("Amazon.Lambda.origin(region:)", expected: 3) { Benchmark.consume(Amazon.Lambda.origin(region: "eu-west-1")) }
            Self.record("Amazon.Lambda.dualStackOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.Lambda.dualStackOrigin(region: "eu-west-1")) }
            Self.record("Amazon.Lambda.fipsOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.Lambda.fipsOrigin(region: "eu-west-1")) }
            Self.record("Amazon.Lambda.fipsDualStackOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.Lambda.fipsDualStackOrigin(region: "eu-west-1")) }
        }

        @Test
        func `A choice read from its text`() {
            let content = "{\"PayloadChunk\":{}}".utf8.map(Byte.init(bitPattern:))
            Self.record("Amazon.Lambda.Alternatives.parse(_:)", expected: 6) {
                do throws(JSON.Error) { Benchmark.consume(try Amazon.Lambda.InvokeWithResponseStreamResponseEvent.coder.parse(content.span)) } catch {}
            }
        }
    }
#endif
