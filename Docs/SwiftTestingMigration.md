# Swift Testing migration plan

MCPKit's unit tests already use [Swift Testing](https://developer.apple.com/xcode/swift-testing/) (`import Testing`, `@Suite`, `@Test`) rather than XCTest.

## Current state

- `Tests/MCPKitTests` is a Swift Testing suite.
- The stdio fixture verifies that registration failures exit with a diagnostic.
- CI runs `swift test`, which discovers Swift Testing cases.

## Remaining work (optional)

1. Prefer parameterized `@Test(arguments:)` wherever a table of inputs replaces copy-pasted cases (already used for non-finite doubles).
2. Keep process-level stdio fixtures as separate executables.
   Leave them outside XCTest-style `XCTestCase` subclasses.
3. When adding new MCP server integration tests, favor in-memory transports and Swift Testing suites over XCTest expectations.
4. Do not reintroduce `XCTest` imports unless a dependency forces it.

Contributors can use Swift Testing for day-to-day work.
