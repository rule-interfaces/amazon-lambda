import Amazon_Lambda
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Amazon.Lambda.API Tests` {}

extension `Amazon.Lambda.API Tests` {
    @Test(arguments: try Example.all())
    func `each request and reply of the model is read and written as Amazon states it`(example: Example) async throws {
        var headers = example.replied.headers.map { field($0.name, $0.value) }
        if example.replied.isDocument { headers.append(field("Content-Type", "application/json")) }
        let lambda = Capture(HTTP.Router.Response(status: .init(example.status), headers: .init(headers), content: example.replied.body))
        let seed = Capture(HTTP.Router.Response(status: .serviceUnavailable))
        do {
            _ = try await seed.api.accountSettings.getAccountSettings()
        } catch {}
        var asked = try #require(seed.requests.first)
        asked.method = .init(rawValue: example.method) ?? asked.method
        asked.target = .init(unchecked: example.target)
        asked.headers = .init(example.asked.headers.map { field($0.name, $0.value) })
        if example.asked.isDocument { asked.headers.append(field("Content-Type", "application/json")) }
        asked.content = example.asked.body

        let answer = await HTTP.answer(asked, with: lambda.api)
        let sent = try #require(lambda.requests.first)

        #expect(sent.method == asked.method)
        let (path, query) = Example.parts(sent.target.reference ?? "")
        #expect(path == Example.parts(example.target).path)
        #expect(query == Example.parts(example.target).query)
        for header in example.asked.headers { #expect(sent.headers[.init(unchecked: header.name)].first?.text == header.value) }
        if example.asked.isDocument {
            #expect(try Example.members(sent.content) == Example.members(example.asked.body))
        } else {
            #expect((sent.content ?? []) == (example.asked.body ?? []))
        }
        #expect(answer.status.isSuccessful, "\(answer.status): \(text(answer.content))")
        for header in example.replied.headers { #expect(answer.headers[.init(unchecked: header.name)].first?.text == header.value) }
        if example.replied.isDocument {
            #expect(try Example.members(answer.content) == Example.members(example.replied.body))
        } else {
            #expect((answer.content ?? []) == (example.replied.body ?? []))
        }
    }

    @Test
    func `the model gives examples of forty-eight operations`() throws {
        let examples = try Example.all()

        #expect(examples.count == 51)
        #expect(Set(examples.map(\.operation)).count == 48)
    }
}
