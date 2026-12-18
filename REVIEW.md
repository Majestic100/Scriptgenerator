# Review instructions

Failure in this repo means the script generator produces broken or wrong scripts, the server fails on Render, or an API key (for example the model provider key) leaks into code, logs or the client bundle. Those are always Important.

- A claim about behavior needs a file and a line as evidence.
- If a bug is part of a pattern, say so, so every case gets fixed.
- When `server.ts` or API routes change, check input validation, error handling for failed model calls, and that keys are only read on the server.
- Skip lockfiles, generated code and build output, and anything CI already checks (typecheck, tests, build).
- Style and naming are a Nit. Report five of those at most.
