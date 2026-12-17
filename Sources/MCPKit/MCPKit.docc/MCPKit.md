# ``MCPKit``

Scaffolding for exposing Swift app features as a Model Context Protocol server.

## Overview

`MCPKit` adds a small application layer around the official MCP Swift SDK.
Register tools, prompts, and resources on the SDK’s `Server`.
Use ``StdioBootstrap`` when a synchronous app entry point needs to run that server over stdio.

The package also includes helpers for JSON-backed tool descriptors, loose argument coercion, result builders, prompt validation, and JSONL activity logging.

Client configuration metadata and installation belong to the separate `MCPClientInstall` package.
See <doc:ClientInstallMigration> for a migration checklist when moving snippet generation out of a host app.

## Topics

### Server

- ``StdioBootstrap``
- <doc:ActivityLogging>
- <doc:ClientInstallMigration>

### Tool descriptors

- ``mcpTools(from:)``
- ``mcpTool(from:)``
- ``mcpValue(_:)``

### Arguments and results

- ``stringArgument(_:_:)``
- ``intArgument(_:_:)``
- ``optionalString(_:_:)``
- ``textResult(_:isError:)``
- ``errorResult(_:)``
- ``jsonResult(_:)``
- ``missingArgument(_:)``

### Prompts and logging

- ``PromptError``
- ``JSONLLog``
