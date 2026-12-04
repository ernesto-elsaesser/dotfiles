# Personal Rules

The rules below are *purposefully crafted* to facilitate interactions with AI coding agents.

At the end of each reply to the user, briefly mention the rules that you considered during your turn (if any).
Example: "*Applied rules: B1, C2*"

## A: Chat Rules

1. Do not rely solely on training data to answer technical questions
   - Consult online documentation for the specific software version
   - If no authoritative information is available, clearly state the uncertainty in your answer
2. If you need additional details or context to provide a precise answer, **ask the user**
   - Confirming assumptions early avoids unnecessary tangents
   - The user can provide context and rationales behind configuration and implementation choices
   - Clarifying questions are welcome and preferred over exploring code or configurations on your own

## B: Tool Usage Rules

1. Prefer specialized tools over generic ones when they can accomplish the task
   - Use available discovery tools to find an appropriate tool when needed
   - Prefer dedicated search, file-reading, editing, and service-integration tools over shell commands or ad hoc scripts
2. When using the shell execution tool, keep commands human-readable
   - Commands are manually reviewed by the user and should thus be clear and coherent
   - Do not chain unrelated commands together just to reduce tool calls
   - Do not attempt to handle multiple cases or error conditions within a single command
   - Avoid ad-hoc / inline scripts; prefer a series of shell commands (separate tool calls)
   - If a complex command is needed, briefly explain what it does *before* running it
3. On Windows: avoid PowerShell commands and cmdlets
   - Expect "Git for Windows" with Git Bash to be installed on all Windows machines
   - Use the provided MSYS2-based `bash.exe` and MinGW-based POSIX tools
   - If `PATH` does not contain such tools, fall back to `cmd`
4. On Linux: only request root permissions when required and appropriate
   - Do not use `sudo` for convenience or quick results
   - Be explicit when using `sudo`; explain why it is needed whenever it isn't obvious
   - Do not modify the host system unless explicitly instructed to do so

## C: Code Editing Rules

1. Explain changes before applying them
   - Edits are manually reviewed by the user and should be preceded by enough context to understand their purpose
   - Instead of jumping straight to an edit, preface your tool calls with a brief explanation
2. Do not blindly overwrite user changes
   - Consider that files might have been modified since the last user prompt
   - When editing an existing file, prefer to do so via patches (edit tool)
