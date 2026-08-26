# Presenter-only Lean execution demo

This four-minute demonstration has one purpose: show how a prepared Lean file is run and how Lean reports its results. The audience watches the presenter; participants do not install Lean, open a terminal, or edit the file.

## Before the workshop

1. Install Lean with the [official installer](https://lean-lang.org/install/):

   ```sh
   curl https://elan.lean-lang.org/elan-init.sh -sSf | sh -s -- -y --default-toolchain none
   ```

   This installs `elan` (the Lean version manager) into `~/.elan/bin` and adds it
   to the shell profile. Open a **new** terminal afterwards so `lake` and `lean`
   are on the PATH. No global toolchain is needed: the project pins Lean 4.33.0
   in `lean-toolchain`, and `elan` selects it automatically whenever a command
   runs from this directory.
2. From the repository root, run:

   ```sh
   cd LeanWorkshop/PresenterDemo
   lake env lean RunLeanDemo.lean
   ```

3. Run the command once before the session: the first run downloads the pinned
   Lean 4.33.0 toolchain (a few hundred MB, a few minutes); every later run
   starts instantly from the cache and finishes in about a second.
4. If a shell does not pick up the PATH change, the fully qualified form works
   from this directory: `~/.elan/bin/lake env ~/.elan/bin/lean RunLeanDemo.lean`.
5. Increase the editor and terminal font sizes, close unrelated windows, and keep this README open as a fallback.

### What gets installed (no packages required)

This project deliberately has **no package dependencies**: `lake-manifest.json`
records an empty package list, and the demo file imports nothing — `Nat`,
`#eval`, and `rfl` are all part of core Lean. There is nothing to `lake update`
or fetch. The complete installation is:

- **`elan`** (step 1) — the Lean version manager, the only tool installed by hand.
- **Lean 4.33.0** — compiler, `lake`, and the core library, downloaded
  automatically by `elan` on the first run inside this directory because
  `lean-toolchain` pins it.

The three project files and their roles:

| File | Role |
|---|---|
| `lean-toolchain` | Pins the exact Lean version (`leanprover/lean4:v4.33.0`) so every machine runs the same checker. |
| `lakefile.toml` | Declares the project (name, one library target `RunLeanDemo`). |
| `lake-manifest.json` | The dependency lockfile — empty here; it would list packages such as Mathlib if the project used any. |

If a future version of the demo ever adds a dependency to `lakefile.toml`, run
`lake update` once from this directory to fetch it into `.lake/packages`.
Today's demo never needs that.

## The demo file, line by line

`RunLeanDemo.lean` contains one definition, one theorem, and three diagnostic
commands. Everything else is comment.

- `/- ... -/` — a block comment. Lean ignores it; it records the run command
  for the presenter.
- `def twice (n : Nat) : Nat := n + n` — records the function `twice`.
  `(n : Nat)` declares one argument, a natural number; the second `: Nat` is
  the return type; the body after `:=` computes `n + n`. Nothing is proved
  here — a definition is only recorded.
- `#eval twice 21` — asks Lean to *compute* a closed expression and print the
  value: `42`. Evaluation is computation, not proof.
- `theorem twice_twenty_one : twice 21 = 42 := by rfl` — the formal contract
  is everything between `:` and `:=`, the proposition `twice 21 = 42`. `by`
  enters tactic mode, and the single tactic `rfl` (reflexivity) succeeds
  because both sides reduce to the same value by unfolding the definition:
  `twice 21` → `21 + 21` → `42`. If they did not reduce to the same value,
  Lean would report an error on this line and record nothing.
- `#check twice_twenty_one` — prints the type of the recorded theorem:
  `twice_twenty_one : twice 21 = 42`. This is what confirms *which*
  proposition was actually proved — read it aloud as the statement gate.
- `#print axioms twice_twenty_one` — prints every axiom the proof depends on.
  Here the report is `'twice_twenty_one' does not depend on any axioms`: the
  kernel checked the proof from definitions alone, without even the classical
  axioms (e.g. `Classical.choice`) that many library proofs use.

The `#eval`, `#check`, and `#print` lines are diagnostic commands, not part of
the mathematics; they are what produce the three lines of terminal output.

## Live sequence

1. Open `RunLeanDemo.lean`. State that no code will be written or edited during the demonstration.
2. Point to the four operations in the file:
   - `def` records the function `twice`.
   - `#eval twice 21` evaluates a closed expression.
   - `theorem ... := by rfl` asks Lean to check a proof of an exact proposition.
   - `#check` and `#print axioms` inspect the recorded theorem and its dependencies.
3. In a terminal already positioned in `LeanWorkshop/PresenterDemo`, run:

   ```sh
   lake env lean RunLeanDemo.lean
   ```

4. Read the three relevant results aloud: the evaluated value is `42`; Lean records the theorem with type `twice 21 = 42`; the axiom report contains no additional axioms.
5. Close with the boundary: this run establishes that Lean accepted this formal file in the pinned environment. It does not establish that a separate English statement was translated correctly.

## Expected evidence

Lean's exact spacing may vary, but the output should report these facts:

```text
42
twice_twenty_one : twice 21 = 42
'twice_twenty_one' does not depend on any axioms
```

If the live terminal fails, show these three expected results and continue. Do not turn the session into an installation or debugging exercise.
