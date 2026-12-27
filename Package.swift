// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "amazon-lambda",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Amazon Lambda", targets: ["Amazon Lambda"]),
        .library(name: "Amazon Lambda HTTP Client", targets: ["Amazon Lambda HTTP Client"]),
        .library(name: "Amazon Lambda Test Support", targets: ["Amazon Lambda Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Amazon Lambda HTTP Client: the region's address over an http-client that signs"),
        .trait(name: "Generator", description: "Amazon Lambda Generator: writes the Generated folders from the pinned Smithy model"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/amazon-event-stream", branch: "main"),
        .package(url: "https://github.com/rule-codes/amazon-publications", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/amazon-signature",
            branch: "main",
            traits: [.trait(name: "HTTPClient", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/amazon-smithy",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["AmazonEventStream", "Either", "Form", "Interface", "JSON", "Stream"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["IETF_RFC_3339", "IETF_RFC_4648", "Macros"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["IETF_RFC_3339", "Macros"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/file-system", branch: "main"),
    ],
    targets: [
        .target(
            name: "Amazon Lambda Types",
            dependencies: [
                .product(name: "Amazon", package: "amazon-publications"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Amazon Lambda",
            dependencies: [
                .target(name: "Amazon Lambda Types"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Amazon Lambda HTTP Client",
            dependencies: [
                .target(name: "Amazon Lambda"),
                .product(name: "Amazon Signature", package: "amazon-signature", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Amazon Signature HTTP Client", package: "amazon-signature", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Amazon Lambda Test Support",
            dependencies: [
                .target(name: "Amazon Lambda")
            ]
        ),
        .executableTarget(
            name: "Amazon Lambda Generator",
            dependencies: [
                .product(name: "Amazon Smithy Command", package: "amazon-smithy", condition: .when(traits: ["Generator"])),
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"])),
            ]
        ),
        .testTarget(
            name: "Amazon Lambda Tests",
            dependencies: [
                .target(name: "Amazon Lambda"),
                .target(name: "Amazon Lambda HTTP Client"),
                .target(name: "Amazon Lambda Test Support"),
                .product(name: "Amazon Event Stream", package: "amazon-event-stream", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Amazon Signature", package: "amazon-signature", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Byte", package: "byte"),
                .product(name: "File System", package: "file-system"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "JSON", package: "json"),
            ]
        ),
        .testTarget(
            name: "Amazon Lambda Test Support Tests",
            dependencies: [
                .target(name: "Amazon Lambda"),
                .target(name: "Amazon Lambda Test Support"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
