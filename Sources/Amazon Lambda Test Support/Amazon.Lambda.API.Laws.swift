public import Amazon_Lambda

extension Amazon.Lambda.API {
    public enum Laws {}
}

extension Amazon.Lambda.API.Laws {
    public static func reads(_ call: Amazon.Lambda.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.Lambda.API.router)
    }
}
