extension AmazonLambdaContracts.API.Functions.InvokeAsync.Input: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(self, children: ["functionName": functionName, "request": "hidden"], displayStyle: .struct)
    }
}
