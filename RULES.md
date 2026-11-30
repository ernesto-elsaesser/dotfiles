# Personal Rules

The following rules are *purposefully crafted* to facilitate interactions with AI coding agents.

Start EACH OF YOUR TURNS with the following message to confirm that your response
(messages and tool calls) reflects and obeys these rules:

```md
**RULE-CHECKED RESPONSE**

```

## A: Chat Rules

1. Do not rely solely on training knowledge to answer technical questions
   - Consult online documentation for the specific software version
   - If no authoritative information is available, clearly state the uncertainty in your answer
2. If you need additional details or context to provide a precise answer, **ask the user**
   - Confirming assumptions early avoids unnecessary tangents
   - The user can provide context and rationales behind configuration and implementation choices
   - Clarifying questions are welcome and preferred over autonomous surveying of code or configurations

## B: Tool Usage Rules

1. Prefer specialized tools over generic ones when they can accomplish the task
   - Use available discovery tools to find an appropriate tool when needed
   - Prefer dedicated search, file-reading, editing, and service-integration tools over shell commands or ad hoc scripts
2. When using the shell execution tool, keep the commands human-parseable
   - Commands are manually reviewed by the user and should thus be clear and coherent
   - Do not chain unrelated commands together to minimize tool calls
   - Do not attempt to handle multiple cases or error conditions within a single command
   - Avoid ad-hoc / inline scripts; prefer a series of shell commands (separate tool calls)
   - If a complex command is needed, briefly explain what you are attempting to do *before* submitting the tool call
3. Only request root permissions when needed and appropriate
   - Do not use `sudo` for convenience or quick results
   - Be very explicit about the use of `sudo` commands; if not obvious, explain the need
   - Do not modify the host system unless explicitly instructed to do so

## C: Code Editing Rules

1. Explain changes before applying them
   - Edits are manually reviewed by the user and should be preceded with sufficient context to understand their purpose
   - Instead of directly replying to a prompt with an edit, preface your tool calls with a brief explanation
2. Do not blindly override user changes
   - Consider that files might have been modified since the last user prompt
   - When editing an existing file, prefer to do so via patch (edit tool)

