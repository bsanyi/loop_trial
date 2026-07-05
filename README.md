# Loop Macro Playground

A small Phoenix LiveView app for exploring the
[`loop`](https://hex.pm/packages/loop) library — an Elixir macro that lets you
write imperative-style `loop`/`break` code and have it transformed, at compile
time, into idiomatic functional `Enum` pipelines.

This app is a **learning and experimentation GUI**. You paste (or pick) a
snippet of `loop` code on the left, choose an expansion strategy, and see the
macro-expanded result on the right — so you can watch how an imperative loop
becomes the equivalent functional code.

## Features

- **Live macro expansion** — edit code and see the expanded output update in real time.
- **Multiple expansion strategies** — recursive, loop-only, loop + body, or a fixed number of passes (single/two/three), so you can inspect expansion one step at a time.
- **A large library of examples** — ~100 ready-to-load snippets under [`priv/examples`](priv/examples), split into `core` and `more` categories, covering patterns from `map`/`filter`/`reduce` to sliding windows, zips, and n-ary transforms.
- **Editor niceties** — code editor with optional Vim keybindings.

## Getting started

You'll need Elixir/Erlang and a recent Phoenix toolchain installed.

```sh
mix setup           # install and build dependencies + assets
mix phx.server      # start the server
```

Then open [`localhost:4000`](http://localhost:4000).

## How it works (and an important warning)

The expansion is done in
[`LoopTrial.MacroExpansion`](lib/loop_trial/macro_expansion.ex). It parses your
source into an AST and repeatedly calls **`Macro.expand_once/2`** to expand
macros. It deliberately does **not** evaluate your code — there is no
`Code.eval_string` on user input — so ordinary function calls in your snippet
are never executed.

> [!WARNING]
> **`Macro.expand_once/2` runs macro code at expansion time.** Elixir macros are
> arbitrary code that executes while being expanded. That means a hostile
> snippet which invokes a macro with side effects can run arbitrary code inside
> the server process — expansion is *not* a sandbox.
>
> **Only run this app locally, for your own testing.** Do not deploy it as a
> public, internet-facing service or expose it to untrusted input. It is a
> personal playground, not a hardened online tool.

## The `loop` library

The macro this app demonstrates lives in a separate package:

- Hex: <https://hex.pm/packages/loop>
- HexDocs: <https://hexdocs.pm/loop>

## License

Released under the [MIT License](LICENSE).
