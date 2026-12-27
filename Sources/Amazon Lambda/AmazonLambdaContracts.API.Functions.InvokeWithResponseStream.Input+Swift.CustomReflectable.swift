extension AmazonLambdaContracts.API.Functions.InvokeWithResponseStream.Input: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(self, children: ["functionName": functionName, "query": query, "headers": headers, "request": "hidden"], displayStyle: .struct)
    }
}
