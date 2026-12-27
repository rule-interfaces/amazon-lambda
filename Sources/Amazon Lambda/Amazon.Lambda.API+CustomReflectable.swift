extension AmazonLambdaContracts.API.Functions.Invoke.Input: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(self, children: ["functionName": functionName, "query": query, "headers": headers, "request": "hidden"], displayStyle: .struct)
    }
}

extension AmazonLambdaContracts.API.Functions.InvokeAsync.Input: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(self, children: ["functionName": functionName, "request": "hidden"], displayStyle: .struct)
    }
}

extension AmazonLambdaContracts.API.Functions.InvokeWithResponseStream.Input: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(self, children: ["functionName": functionName, "query": query, "headers": headers, "request": "hidden"], displayStyle: .struct)
    }
}

extension AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackSuccess.Input: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(self, children: ["callbackId": callbackId, "request": "hidden"], displayStyle: .struct)
    }
}
