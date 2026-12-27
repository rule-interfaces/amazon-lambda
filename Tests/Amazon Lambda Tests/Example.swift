import Byte
import File_System
import IETF_RFC_3986
import JSON

struct Example: Sendable, CustomStringConvertible {
    let operation: String
    let title: String
    let method: String
    let status: Int
    let asked: Wire
    let replied: Wire

    var description: String { "\(operation): \(title)" }
}

extension Example {
    /// What one side of an example puts on the wire, as the model binds its members.
    struct Wire: Sendable {
        var path = ""
        var query: [String] = []
        var headers: [(name: String, value: String)] = []
        var body: [Byte]?
        var isDocument = false
    }

    static func all() throws -> [Self] {
        let folder = #filePath.split(separator: "/", omittingEmptySubsequences: false).dropLast(2).joined(separator: "/")
        // The model's examples write a timestamp as text, while the service's protocol, restJson1, sends seconds since 1970:
        // the one such text is read here as the number that protocol sends.
        let model = String(decoding: try File(File.Path("\(folder)/Fixtures/smithy.json")).read.bytes().map(\.bitPattern), as: UTF8.self)
            .replacing("\"2016-11-21T19:49:20.006Z\"", with: "1479757760.006")
        let content = model.utf8.map(Byte.init(bitPattern:))
        let shapes = try JSON.coder.parse(content.span)["shapes"]
        var examples: [Self] = []
        for (name, shape) in shapes.object ?? [] {
            for example in shape["traits"]["smithy.api#examples"].array ?? [] {
                let http = shape["traits"]["smithy.api#http"]
                var replied = wire(example["output"], shapes[shape["output"]["target"].value.string ?? ""], shapes)
                let stated = replied.status
                replied.status = nil
                var asked = wire(example["input"], shapes[shape["input"]["target"].value.string ?? ""], shapes)
                asked.wire.path = path(http["uri"].value.string ?? "", asked.labels, query: &asked.wire.query)
                examples.append(
                    Self(
                        operation: String(name.split(separator: "#").last ?? ""),
                        title: example["title"].value.string ?? "",
                        method: http["method"].value.string ?? "",
                        status: stated ?? Int(text(http["code"])) ?? 200,
                        asked: asked.wire,
                        replied: replied.wire
                    )
                )
            }
        }
        return examples
    }

    static func wire(_ value: JSON, _ shape: JSON, _ shapes: JSON) -> (wire: Wire, labels: [String: String], status: Int?) {
        var wire = Wire()
        var labels: [String: String] = [:]
        var status: Int?
        var members: [(String, JSON)] = []
        for (name, member) in shape["members"].object ?? [] {
            let given = value[name]
            guard !given.isNull else { continue }
            let traits = member["traits"]
            if !traits["smithy.api#httpLabel"].isNull {
                labels[name] = text(given)
            } else if let query = traits["smithy.api#httpQuery"].value.string {
                wire.query.append("\(query)=\(text(given))")
            } else if let header = traits["smithy.api#httpHeader"].value.string {
                wire.headers.append((header, text(given)))
            } else if !traits["smithy.api#httpResponseCode"].isNull {
                status = Int(text(given))
            } else if !traits["smithy.api#httpPayload"].isNull {
                if shapes[member["target"].value.string ?? ""]["type"].value.string == "blob" {
                    wire.body = text(given).utf8.map(Byte.init(bitPattern:))
                } else {
                    wire.body = bytes(given)
                    wire.isDocument = true
                }
            } else {
                members.append((name, given))
            }
        }
        if !members.isEmpty {
            wire.body = bytes(JSON.object(members))
            wire.isDocument = true
        }
        return (wire, labels, status)
    }

    static func path(_ uri: String, _ labels: [String: String], query: inout [String]) -> String {
        let parts = uri.split(separator: "?", maxSplits: 1)
        if parts.count == 2 { query += parts[1].split(separator: "&").map(String.init) }
        var path = String(parts[0])
        for (name, value) in labels {
            let escaped = IETF.RFC.`3986`.percentEncode(value.utf8, allowing: .unreserved)
            path = path.replacing("{\(name)}", with: String(decoding: escaped, as: UTF8.self))
        }
        return path
    }

    static func bytes(_ json: JSON) -> [Byte] {
        var written: [UInt8] = []
        do { try JSON.coder.serialize(json, into: &written) } catch { return [] }
        return written.map(Byte.init(bitPattern:))
    }

    static func text(_ json: JSON) -> String {
        json.value.string ?? "\(json.value)"
    }

    var target: String {
        let query = asked.query.map { pair in
            let parts = pair.split(separator: "=", maxSplits: 1, omittingEmptySubsequences: false)
            guard parts.count == 2 else { return pair }
            return "\(parts[0])=" + String(decoding: IETF.RFC.`3986`.percentEncode(parts[1].utf8, allowing: .unreserved), as: UTF8.self)
        }
        return query.isEmpty ? asked.path : "\(asked.path)?\(query.joined(separator: "&"))"
    }

    static func decoded(_ text: some StringProtocol) -> String {
        String(decoding: IETF.RFC.`3986`.percentDecode(String(text).utf8), as: UTF8.self)
    }

    static func parts(_ target: String) -> (path: String, query: [String]) {
        let parts = target.split(separator: "?", maxSplits: 1, omittingEmptySubsequences: false)
        let path = parts[0].split(separator: "/").map { decoded($0) }.joined(separator: "/")
        let query = parts.count == 2 ? parts[1].split(separator: "&").map { decoded($0) }.sorted() : []
        return (path, query)
    }

    static func flat(_ json: JSON, at path: String = "") -> [String] {
        if let object = json.object { return ["\(path){}"] + object.flatMap { flat($0.value, at: "\(path).\($0.key)") } }
        if let array = json.array { return ["\(path)[]"] + array.enumerated().flatMap { flat($0.element, at: "\(path)[\($0.offset)]") } }
        return ["\(path)=" + (json.value.string.map { "\"\($0)\"" } ?? "\(json.value)")]
    }

    static func members(_ content: [Byte]?) throws -> [String] {
        let content = content ?? []
        return flat(try JSON.coder.parse(content.span)).sorted()
    }
}
