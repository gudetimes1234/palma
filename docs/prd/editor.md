# PRD: palma, a modal terminal text editor

## Why
A learning project: build a small vim-like editor in Gleam, on the Erlang
target, by hand. The user writes the code; Claude explains each step and
reviews it. Nothing runs in auto mode.

## Goal
`gleam run -- file.txt` opens the file in the terminal. Normal, Insert and
Command modes let you move around, edit, save and quit, like a small vim.

## Non-goals
Plugins, multiple windows or buffers, a config file, Unicode width tables
beyond graphemes, the JavaScript target.

## Design
- Elm-style core, kept pure so it can be tested without a terminal:
  - `update(model, key) -> #(Model, List(Effect))`
  - `view(model, size) -> String`
- A thin main loop runs the effects (save, quit) and writes each frame.
- Terminal access goes through a small Erlang FFI file:
  - `shell:start_interactive({noshell, raw})` for raw mode
  - `io:get_chars/2` to read keys
  - `io:rows/0` and `io:columns/0` for the window size
  - `io:put_chars/1` for output
- Modules: `palma/terminal`, `palma/key`, `palma/buffer`, `palma/editor`,
  `palma/view`, `palma_ffi.erl`.
- Dependencies: `simplifile` (files), `argv` (arguments).

## Milestones
1. Raw mode and key echo: FFI bindings; print key codes; quit on `q`;
   restore the terminal on exit.
2. Key decoding: bytes to a `Key` type (characters, Ctrl, Esc, arrow keys,
   Enter, Backspace), with tests.
3. Drawing the screen: clear the screen, `~` rows, status bar, cursor
   position, sized to the terminal.
4. Open a file: argv, read it, split it into lines, vertical scrolling,
   columns counted by grapheme.
5. Normal-mode movement: `h j k l 0 $ w b gg G`, cursor clamping, tests.
6. Insert mode: `i a o O`, Esc, typing, Backspace (joins lines), Enter
   (splits lines), with buffer tests.
7. Command-line mode: `:w :q :wq :q!`, the dirty flag, status messages.
8. Operators and counts: `x dd yy p`, `3j`, `2dd`, pending-key state.
9. Undo and search: `u` with a stack of earlier buffers, `/pattern`, `n`.

Stretch: horizontal scrolling, visual mode, syntax highlighting, a zipper
buffer.

## Done when
Each milestone passes `gleam build`, `gleam test` and
`gleam format --check src test`, and the user has tried it by hand in a
real terminal.
