import MCPKit

private struct FixtureFailure: Error {}

StdioBootstrap.runOverStdioUntilExit(name: "Fixture") { _ in
    throw FixtureFailure()
}
