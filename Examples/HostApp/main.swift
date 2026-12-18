import MCP
import MCPKit

StdioBootstrap.runOverStdioUntilExit(name: "MCPKitExample", version: "0.1.0") { server in
    let echo = Tool(
        name: "echo",
        description: "Echoes a message argument.",
        inputSchema: [
            "type": "object",
            "properties": ["message": ["type": "string"]],
            "required": ["message"]
        ]
    )
    await server.addTool(echo) { arguments, _ in
        guard let message = optionalString(arguments, "message") else {
            return missingArgument("message")
        }
        return textResult(message)
    }

    let greet = Prompt(name: "greet", description: "A short greeting.", arguments: [
        .init(name: "name", description: "Who to greet", isRequired: true)
    ])
    await server.addPrompt(greet) { arguments, _ in
        guard let who = promptArgument(arguments, "name") else {
            throw MCPError.invalidParams("Expected a valid name.")
        }
        return GetPrompt.Result(messages: [.user(.text("Please greet \(who)."))])
    }
}
