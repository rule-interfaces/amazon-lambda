#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Lambda
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Mirrors that hide a payload`() {
            let invoke = AmazonLambdaContracts.API.Functions.Invoke.Input(functionName: "orders", .init(), .init(), [])
            let later = AmazonLambdaContracts.API.Functions.InvokeAsync.Input(functionName: "orders", [])
            let stream = AmazonLambdaContracts.API.Functions.InvokeWithResponseStream.Input(functionName: "orders", .init(), .init(), [])
            let success = AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackSuccess.Input(callbackId: "c", [])
            Self.record("AmazonLambdaContracts.API.Functions.Invoke.Input.customMirror", expected: 5) { Benchmark.consume(invoke.customMirror) }
            Self.record("AmazonLambdaContracts.API.Functions.InvokeAsync.Input.customMirror", expected: 4) { Benchmark.consume(later.customMirror) }
            Self.record("AmazonLambdaContracts.API.Functions.InvokeWithResponseStream.Input.customMirror", expected: 5) { Benchmark.consume(stream.customMirror) }
            Self.record("AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackSuccess.Input.customMirror", expected: 4) { Benchmark.consume(success.customMirror) }
        }

        @Test
        func `The framing of a streamed reply`() {
            Self.record("AmazonLambdaContracts.API.Functions.InvokeWithResponseStream.stream", expected: 1) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.InvokeWithResponseStream.stream)
            }
        }
    }
#endif
